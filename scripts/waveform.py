#!/usr/bin/env python3
"""Render ENGG56 handshake timing evidence from an Icarus Verilog VCD."""

import argparse
from bisect import bisect_left
from dataclasses import dataclass
from pathlib import Path
import re

from matplotlib import use

use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon
from matplotlib.ticker import MaxNLocator


SIGNAL_GROUPS = {
    "reset": ("CLK_A", "CLK_B", "RESET", "reset_a", "reset_b"),
    "input": ("CLK_A", "IN_VALID", "IN_READY", "DATA_IN"),
    "cdc": ("CLK_A", "CLK_B", "req", "req_b", "ack", "ack_a", "cdc_data"),
    "output": ("CLK_B", "RX_DONE", "OUT_VALID", "OUT_READY", "DATA_OUT", "OUT_DONE"),
    "done": ("CLK_B", "RX_DONE", "OUT_VALID", "OUT_READY", "DATA_OUT", "OUT_DONE"),
}
SIGNAL_NAMES = set().union(*SIGNAL_GROUPS.values())
UNIT_NS = {"s": 1e9, "ms": 1e6, "us": 1e3, "ns": 1, "ps": 1e-3, "fs": 1e-6}
INK = "#17243a"
MUTED = "#475569"
GRID = "#dbe4ef"
BLUE = "#145ea8"
TEAL = "#087b68"
PURPLE = "#6842a2"
GOLD = "#8b570b"


@dataclass
class Signal:
    width: int
    changes: list[tuple[int, str]]

    def before(self, tick: int) -> str:
        index = bisect_left(self.changes, (tick, ""))
        return self.changes[index - 1][1] if index else "x"

    def edges(self, value: str) -> list[int]:
        opposite = "0" if value == "1" else "1"
        return [
            tick
            for (_, previous), (tick, current) in zip(self.changes, self.changes[1:])
            if previous == opposite and current == value
        ]

    def intervals(self, start: int, stop: int):
        left = start
        value = self.before(start)
        for index in range(bisect_left(self.changes, (start, "")), len(self.changes)):
            tick, next_value = self.changes[index]
            if tick >= stop:
                break
            if tick > left:
                yield left, tick, value
            left, value = tick, next_value
        yield left, stop, value


@dataclass
class Trace:
    ns_per_tick: float
    last_tick: int
    signals: dict[str, Signal]


@dataclass
class Panel:
    title: str
    caption: str
    start: int
    stop: int
    signals: tuple[str, ...]
    markers: tuple[tuple[int, str], ...] = ()


def read_vcd(path: Path, dut_scope: str) -> Trace:
    """Read DUT signal changes and keep numeric time in VCD ticks."""
    scope = []
    declaration = []
    definitions = {}
    ns_per_tick = None
    with path.open(encoding="ascii") as source:
        for line in source:
            declaration.extend(line.split())
            if not declaration or declaration[-1] != "$end":
                continue
            directive, *fields = declaration[:-1]
            declaration.clear()
            if directive == "$scope":
                scope.append(fields[1])
            elif directive == "$upscope":
                scope.pop()
            elif directive == "$timescale":
                match = re.fullmatch(r"(1|10|100)(s|ms|us|ns|ps|fs)", "".join(fields))
                if not match:
                    raise ValueError(f"escala VCD inválida {' '.join(fields)}")
                ns_per_tick = int(match[1]) * UNIT_NS[match[2]]
            elif directive == "$var" and ".".join(scope) == dut_scope:
                _, width, ident, name, *_ = fields
                if name in SIGNAL_NAMES:
                    definitions[name] = (ident, int(width))
            elif directive == "$enddefinitions":
                break

        missing = sorted(SIGNAL_NAMES - definitions.keys())
        if missing:
            raise ValueError(f"sinais ausentes em {dut_scope} no VCD: {', '.join(missing)}")
        if ns_per_tick is None:
            raise ValueError("o VCD não declara $timescale")

        changes = {ident: [] for ident, _ in definitions.values()}
        tick = 0
        for line in source:
            line = line.strip()
            if not line or line.startswith("$"):
                continue
            if line.startswith("#"):
                tick = int(line[1:])
                continue
            if line[0] in "bB":
                value, ident = line[1:].split()
            elif line[0] in "01xXzZ":
                value, ident = line[0], line[1:]
            else:
                continue

            if ident in changes:
                events = changes[ident]
                value = value.lower()
                if events and events[-1][0] == tick:
                    events[-1] = (tick, value)
                elif not events or events[-1][1] != value:
                    events.append((tick, value))

    if tick == 0:
        raise ValueError("o VCD não contém um intervalo de simulação")
    signals = {
        name: Signal(width, changes[ident])
        for name, (ident, width) in definitions.items()
    }
    return Trace(ns_per_tick, tick, signals)


def find_handshake(trace: Trace, start: int, stop: int, period_a: int) -> tuple[tuple[int, str], ...]:
    """Locate 00 → 10 → 11 → 01 → 00, favoring a visible payload change."""
    req, ack = (trace.signals[name] for name in ("req", "ack"))
    payload = trace.signals["cdc_data"]
    transitions = [
        (tick, label)
        for signal, value, label in (
            (req, "1", "REQ ↑"),
            (ack, "1", "ACK ↑"),
            (req, "0", "REQ ↓"),
            (ack, "0", "ACK ↓"),
        )
        for tick in signal.edges(value)
    ]
    sequence = ("REQ ↑", "ACK ↑", "REQ ↓", "ACK ↓")
    observed = []
    first_complete = ()
    for tick, label in sorted(transitions):
        if not start <= tick <= stop or trace.signals["RESET"].before(tick + 1) != "0":
            observed = []
            continue
        if label == "REQ ↑" and ack.before(tick) == "0":
            observed = [(tick, label)]
        elif observed and label == sequence[len(observed)] and tick > observed[-1][0]:
            observed.append((tick, label))
            if len(observed) == len(sequence):
                complete = tuple(observed)
                first_complete = first_complete or complete
                request_time = observed[0][0]
                if payload.before(request_time - 2 * period_a) != payload.before(request_time + 1):
                    return complete
                observed = []
        else:
            observed = []
    return first_complete


def format_times(ticks: list[int], trace: Trace) -> str:
    return ", ".join(f"{tick * trace.ns_per_tick:.12g}" for tick in ticks)


def build_panels(trace: Trace) -> dict[str, Panel]:
    signals = trace.signals
    clock_a = signals["CLK_A"].edges("1")
    clock_b = signals["CLK_B"].edges("1")
    if len(clock_a) < 2 or len(clock_b) < 2:
        raise ValueError("o VCD precisa de pelo menos duas bordas de subida em cada clock")
    period_a = clock_a[1] - clock_a[0]
    period_b = clock_b[1] - clock_b[0]
    reset_falls = signals["RESET"].edges("0")
    reset_rises = signals["RESET"].edges("1")
    done_rises = signals["OUT_DONE"].edges("1")

    # Use the reset interval that produced a complete block when the trace has one.
    # Earlier scenarios can intentionally abort a handshake or a stalled output.
    block_stop = done_rises[0] if done_rises else trace.last_tick
    block_start = max((tick for tick in reset_falls if tick < block_stop), default=0)
    reset_assertion = max((tick for tick in reset_rises if tick < block_start), default=0)

    def sampled_ticks(clock, valid, ready, reset, level="1"):
        return [
            tick for tick in clock
            if block_start <= tick <= block_stop
            and signals[reset].before(tick) == "0"
            and signals[valid].before(tick) == "1"
            and signals[ready].before(tick) == level
        ]

    def panel(key, title, caption, start, stop, markers=()):
        return Panel(
            title, caption, max(0, start), min(trace.last_tick, stop),
            SIGNAL_GROUPS[key], markers,
        )

    def accepts(ticks):
        return tuple((tick, "") for tick in ticks)

    input_ticks = sampled_ticks(clock_a, "IN_VALID", "IN_READY", "reset_a")
    output_ticks = sampled_ticks(clock_b, "OUT_VALID", "OUT_READY", "reset_b")
    stalls = sampled_ticks(clock_b, "OUT_VALID", "OUT_READY", "reset_b", "0")
    phases = find_handshake(trace, block_start, block_stop, period_a)

    # Favor a group that includes an idle cycle between accepted input words.
    gap = next(
        (index for index in range(1, len(input_ticks))
         if input_ticks[index] - input_ticks[index - 1] > period_a),
        1,
    )
    input_index = max(0, gap - 3)
    selected_inputs = input_ticks[input_index:input_index + 4]
    input_first = next(iter(selected_inputs), block_start)
    input_last = selected_inputs[-1] if selected_inputs else block_start + 2 * period_a

    cdc_start = phases[0][0] if phases else block_start
    cdc_end = phases[-1][0] if phases else block_start + 5 * period_b

    output_first = next(iter(output_ticks), block_start)
    stall_time = next(iter(stalls), output_first)
    release = next((tick for tick in output_ticks if tick >= stall_time), None)
    rx_rise = next((tick for tick in signals["RX_DONE"].edges("1") if block_start <= tick <= stall_time), stall_time)
    output_start = min(stall_time - 3 * period_b, rx_rise - period_b)
    output_focus = release if release is not None else stall_time
    output_end = output_focus + 3 * period_b
    selected_outputs = [tick for tick in output_ticks if output_start < tick <= output_focus + 2 * period_b]

    done_time = next(iter(done_rises), output_ticks[-1] if output_ticks else block_start)
    final_outputs = output_ticks[-3:]
    done_start = next(iter(final_outputs), done_time - 2 * period_b) - period_b

    def accepted_caption(ticks):
        return f"Aceites (ns) {format_times(ticks, trace)}" if ticks else "Nenhum aceite observado"

    return {
        "reset": panel(
            "reset", "Reset dos dois domínios",
            "Ativação assíncrona e liberação sincronizada",
            reset_assertion - period_b, block_start + 4 * max(period_a, period_b),
        ),
        "input": panel(
            "input", "Captura na interface de entrada", accepted_caption(selected_inputs),
            input_first - period_a, input_last + period_a, accepts(selected_inputs),
        ),
        "cdc": panel(
            "cdc", "Transferência entre domínios de clock",
            "Sequência REQ/ACK em quatro fases" if phases else "Nenhum ciclo REQ/ACK completo observado",
            cdc_start - 2 * period_a, cdc_end + 2 * max(period_a, period_b), phases,
        ),
        "output": panel(
            "output", "Leitura externa com espera" if stalls else "Leitura externa",
            accepted_caption(selected_outputs),
            output_start, output_end, accepts(selected_outputs),
        ),
        "done": panel(
            "done", "Conclusão da leitura externa",
            accepted_caption(final_outputs) if done_rises else "OUT_DONE não subiu",
            done_start, done_time + period_b, accepts(final_outputs),
        ),
    }


def draw_signal(axis, signal, start, stop, scale, row, color):
    previous_level = None
    for left, right, value in signal.intervals(start, stop):
        x1, x2 = left * scale, right * scale
        if signal.width == 1:
            level = row + {"0": -0.24, "1": 0.24}.get(value, 0)
            if previous_level is not None:
                axis.vlines(x1, previous_level, level, color=color, linewidth=1.3)
            axis.hlines(
                level, x1, x2, color=color, linewidth=1.3,
                linestyle="-" if value in ("0", "1") else "--",
            )
            previous_level = level
            continue

        width = x2 - x1
        tip = min(width / 4, (stop - start) * scale / 140)
        bus = Polygon(
            [
                (x1, row), (x1 + tip, row + 0.23), (x2 - tip, row + 0.23),
                (x2, row), (x2 - tip, row - 0.23), (x1 + tip, row - 0.23),
            ],
            facecolor="#e6f1fb", edgecolor=color, linewidth=1.1,
        )
        axis.add_patch(bus)
        if width > (stop - start) * scale * 0.047:
            try:
                label = f"0x{int(value, 2):0{(signal.width + 3) // 4}X}"
            except ValueError:
                label = value.upper() if len(value) <= 6 else "X/Z"
            axis.text(
                (x1 + x2) / 2, row, label, ha="center", va="center",
                color=INK, fontsize=8.5, fontfamily="monospace",
            )


def draw_panel(axis, trace: Trace, panel: Panel):
    length = len(panel.signals)
    scale = trace.ns_per_tick
    rows = range(length - 1, -1, -1)
    labels = []
    for row, name in zip(rows, panel.signals):
        signal = trace.signals[name]
        label = name if signal.width == 1 else f"{name}[{signal.width - 1}:0]"
        labels.append(label)
        if row % 2:
            axis.axhspan(row - 0.48, row + 0.48, color="#f5f8fc", zorder=0)
        if name.startswith("CLK_"):
            color = MUTED
        elif name in ("req", "req_b", "ack", "ack_a"):
            color = PURPLE
        elif name.endswith(("_READY", "_VALID")):
            color = TEAL
        else:
            color = BLUE
        draw_signal(axis, signal, panel.start, panel.stop, scale, row, color)

    for tick, phase in panel.markers:
        x = tick * scale
        color = PURPLE if phase else GOLD
        axis.axvline(x, ymin=0.01, ymax=0.93, color=color, linestyle="--", linewidth=1, alpha=0.8)
        if phase:
            axis.text(x, length - 0.1, phase, va="top", ha="center", color=color, fontsize=8.5)
        else:
            axis.plot(x, length - 0.34, marker="v", color=color, markersize=4, clip_on=False)

    axis.set_xlim(panel.start * scale, panel.stop * scale)
    axis.set_ylim(-0.48, length + 0.02)
    axis.set_yticks(rows, labels, fontfamily="monospace", fontsize=9, color=INK)
    axis.tick_params(axis="y", length=0, pad=8)
    axis.tick_params(axis="x", colors=MUTED, labelsize=9)
    axis.set_xlabel("Tempo (ns)", color=MUTED)
    axis.xaxis.set_major_locator(MaxNLocator(9))
    axis.grid(axis="x", color=GRID)
    axis.set_axisbelow(True)
    for spine in ("top", "left", "right"):
        axis.spines[spine].set_visible(False)
    axis.spines["bottom"].set_color(GRID)
    axis.set_title(panel.title, loc="left", color=INK, fontsize=12, fontweight="bold", pad=18)
    axis.set_title(panel.caption, loc="right", color=MUTED, fontsize=9, pad=18)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("vcd", type=Path)
    parser.add_argument("output", type=Path, help="arquivo PNG ou SVG")
    parser.add_argument("--scope", default="tb_asic_handshake.dut", help="escopo do DUT no VCD")
    parser.add_argument("--panel", choices=SIGNAL_GROUPS, help="renderiza só o painel selecionado")
    args = parser.parse_args()
    suffix = args.output.suffix.lower()
    if suffix not in (".png", ".svg"):
        parser.error("a extensão da saída deve ser .png ou .svg")

    try:
        trace = read_vcd(args.vcd, args.scope)
        panels = build_panels(trace)
        selected = [panels[args.panel]] if args.panel else list(panels.values())
        heights = [0.32 * len(panel.signals) + 1.02 for panel in selected]
        plt.rcParams.update({"svg.fonttype": "none", "svg.hashsalt": "engg56"})
        figure, axes = plt.subplots(
            len(selected), figsize=(12, sum(heights)), layout="constrained",
            gridspec_kw={"height_ratios": heights}, squeeze=False,
        )
        if len(selected) > 1:
            figure.suptitle("Simulação do handshake assíncrono", color=INK, fontsize=16, fontweight="bold")
        for axis, panel in zip(axes[:, 0], selected):
            draw_panel(axis, trace, panel)
        args.output.parent.mkdir(parents=True, exist_ok=True)
        metadata = {"Date": None} if suffix == ".svg" else None
        figure.savefig(args.output, dpi=160, metadata=metadata)
        plt.close(figure)
    except (OSError, ValueError) as error:
        parser.exit(1, f"{error}\n")


if __name__ == "__main__":
    main()
