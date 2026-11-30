#!/usr/bin/env python3
"""Desenha os diagramas de estados do Sender e do Receiver (docs/fsm_*.png)."""

import argparse
from pathlib import Path

from matplotlib import use

use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch

INK = "#17243a"
MUTED = "#475569"
EDGE = "#52677c"
STYLES = {
    "A": ("#e7f0fb", "#35659c"),
    "B": ("#e6f5f0", "#287965"),
}
BOX_W, BOX_H = 2.15, 0.62


def draw_state(ax, xy, name, note, domain, initial=False):
    fill, line = STYLES[domain]
    x, y = xy
    box = FancyBboxPatch((x - BOX_W / 2, y - BOX_H / 2), BOX_W, BOX_H,
                         boxstyle="round,pad=0.02,rounding_size=0.14",
                         facecolor=fill, edgecolor=line,
                         linewidth=2.4 if initial else 1.3)
    ax.add_patch(box)
    ax.text(x, y + 0.09, name, ha="center", va="center", fontsize=11,
            fontweight="bold", color=INK, family="DejaVu Sans Mono")
    ax.text(x, y - 0.16, note, ha="center", va="center", fontsize=8.5, color=MUTED)


def border_point(a, b):
    """Ponto na borda da caixa centrada em a, na direção de b."""
    (ax_, ay), (bx, by) = a, b
    dx, dy = bx - ax_, by - ay
    if dx == 0 and dy == 0:
        return a
    sx = (BOX_W / 2 + 0.06) / abs(dx) if dx else float("inf")
    sy = (BOX_H / 2 + 0.06) / abs(dy) if dy else float("inf")
    s = min(sx, sy)
    return ax_ + dx * s, ay + dy * s


def draw_edge(ax, a, b, label, rad=0.0, label_offset=(0, 0.14), ha="center"):
    start, end = border_point(a, b), border_point(b, a)
    arrow = FancyArrowPatch(start, end, arrowstyle="-|>", mutation_scale=13,
                            color=EDGE, linewidth=1.3,
                            connectionstyle=f"arc3,rad={rad}")
    ax.add_patch(arrow)
    mx, my = (start[0] + end[0]) / 2, (start[1] + end[1]) / 2
    if rad:
        # Desloca o rótulo para o lado da curvatura.
        dx, dy = end[0] - start[0], end[1] - start[1]
        mx, my = mx + rad * dy * 0.5, my - rad * dx * 0.5
    ax.text(mx + label_offset[0], my + label_offset[1], label, ha=ha, va="center",
            fontsize=8.6, color=INK,
            bbox=dict(boxstyle="round,pad=0.18", facecolor="white", edgecolor="none"))


def draw_loop(ax, xy, label, side="top"):
    x, y = xy
    sign = 1 if side == "top" else -1
    y0 = y + sign * (BOX_H / 2 + 0.02)
    arrow = FancyArrowPatch((x - 0.35, y0), (x + 0.35, y0), arrowstyle="-|>",
                            mutation_scale=11, color=EDGE, linewidth=1.1,
                            connectionstyle=f"arc3,rad={-1.4 * sign}")
    ax.add_patch(arrow)
    ax.text(x, y0 + sign * 0.66, label, ha="center", va="center", fontsize=8.4,
            color=MUTED)


def finish(fig, ax, title, path):
    ax.set_title(title, fontsize=13, fontweight="bold", color=INK, loc="left", pad=10)
    ax.set_aspect("equal")
    ax.axis("off")
    fig.savefig(path, dpi=170, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def sender(path):
    fig, ax = plt.subplots(figsize=(10.5, 4.6))
    s = {
        "CAPTURE": (0.0, 1.0), "LOAD_DATA": (3.4, 1.0), "ASSERT_REQ": (6.8, 1.0),
        "COMPLETE": (0.0, -1.2), "WAIT_ACK_LOW": (3.4, -1.2), "WAIT_ACK_HIGH": (6.8, -1.2),
    }
    draw_state(ax, s["CAPTURE"], "CAPTURE", "IN_READY=1", "A", initial=True)
    draw_state(ax, s["LOAD_DATA"], "LOAD_DATA", "payload ← words[t]", "A")
    draw_state(ax, s["ASSERT_REQ"], "ASSERT_REQ", "REQ ← 1", "A")
    draw_state(ax, s["WAIT_ACK_HIGH"], "WAIT_ACK_HIGH", "REQ=1, payload fixo", "A")
    draw_state(ax, s["WAIT_ACK_LOW"], "WAIT_ACK_LOW", "REQ=0, payload fixo", "A")
    draw_state(ax, s["COMPLETE"], "COMPLETE", "aguarda reset", "A")

    draw_edge(ax, s["CAPTURE"], s["LOAD_DATA"], "aceite com i = 15")
    draw_edge(ax, s["LOAD_DATA"], s["ASSERT_REQ"], "sempre")
    draw_edge(ax, s["ASSERT_REQ"], s["WAIT_ACK_HIGH"], "sempre",
              label_offset=(0.45, 0))
    draw_edge(ax, s["WAIT_ACK_HIGH"], s["WAIT_ACK_LOW"], "ack_a = 1 / REQ ← 0")
    draw_edge(ax, s["WAIT_ACK_LOW"], s["LOAD_DATA"], "ack_a = 0, t < 15\n/ t ← t + 1",
              label_offset=(0.78, 0))
    draw_edge(ax, s["WAIT_ACK_LOW"], s["COMPLETE"], "ack_a = 0, t = 15")

    draw_loop(ax, s["CAPTURE"], "aceite com i < 15 / i ← i + 1")
    draw_loop(ax, s["WAIT_ACK_HIGH"], "ack_a = 0", side="bottom")
    draw_loop(ax, s["WAIT_ACK_LOW"], "ack_a = 1", side="bottom")
    ax.annotate("RESET", xy=(-BOX_W / 2 - 0.05, 1.0), xytext=(-2.0, 1.0),
                arrowprops=dict(arrowstyle="-|>", color=EDGE), va="center",
                fontsize=9, color=MUTED)
    ax.set_xlim(-2.2, 8.2)
    ax.set_ylim(-2.4, 2.2)
    finish(fig, ax, "FSM do Sender (CLK_A)", path)


def receiver(path):
    fig, ax = plt.subplots(figsize=(9.0, 4.6))
    s = {
        "WAIT_REQ_HIGH": (0.0, 1.0), "WAIT_REQ_LOW": (4.6, 1.0),
        "COMPLETE": (0.0, -1.2), "TRANSMIT": (4.6, -1.2),
    }
    draw_state(ax, s["WAIT_REQ_HIGH"], "WAIT_REQ_HIGH", "ACK=0", "B", initial=True)
    draw_state(ax, s["WAIT_REQ_LOW"], "WAIT_REQ_LOW", "ACK=1", "B")
    draw_state(ax, s["TRANSMIT"], "TRANSMIT", "OUT_VALID=1", "B")
    draw_state(ax, s["COMPLETE"], "COMPLETE", "RX_DONE=OUT_DONE=1", "B")

    draw_edge(ax, s["WAIT_REQ_HIGH"], s["WAIT_REQ_LOW"],
              "req_b = 1 / words[r] ← cdc_data, ACK ← 1\n(r = 15: RX_DONE ← 1)",
              rad=-0.28, label_offset=(-0.1, 0.42))
    draw_edge(ax, s["WAIT_REQ_LOW"], s["WAIT_REQ_HIGH"],
              "req_b = 0, r < 15 / ACK ← 0, r ← r + 1",
              rad=-0.28, label_offset=(0, -0.3))
    draw_edge(ax, s["WAIT_REQ_LOW"], s["TRANSMIT"], "req_b = 0, r = 15\n/ ACK ← 0",
              label_offset=(0.72, 0))
    draw_edge(ax, s["TRANSMIT"], s["COMPLETE"], "OUT_READY, o = 15\n/ OUT_DONE ← 1",
              label_offset=(0, 0.28))

    draw_loop(ax, s["TRANSMIT"], "OUT_READY, o < 15 / o ← o + 1\nou espera com OUT_READY = 0",
              side="bottom")
    draw_loop(ax, s["WAIT_REQ_HIGH"], "req_b = 0")
    draw_loop(ax, s["WAIT_REQ_LOW"], "req_b = 1")
    ax.annotate("RESET", xy=(-BOX_W / 2 - 0.05, 1.0), xytext=(-2.0, 1.0),
                arrowprops=dict(arrowstyle="-|>", color=EDGE), va="center",
                fontsize=9, color=MUTED)
    ax.set_xlim(-2.2, 6.0)
    ax.set_ylim(-2.6, 2.2)
    finish(fig, ax, "FSM do Receiver (CLK_B)", path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=Path("docs"))
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    sender(args.out / "fsm_sender.png")
    receiver(args.out / "fsm_receiver.png")


if __name__ == "__main__":
    main()
