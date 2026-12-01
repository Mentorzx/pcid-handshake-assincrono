# Handshake assíncrono em SystemVerilog

Trabalho de Projeto de Circuitos Integrados Digitais (PCID, ENGG56) da UFBA,
com o professor Wagner Luiz Alves de Oliveira, no semestre 2026.2.

O circuito recebe 16 palavras de 16 bits em `CLK_A` e as entrega na mesma
ordem em `CLK_B`. Entre os dois domínios, usa um handshake REQ/ACK de quatro
fases com dois estágios de sincronização para cada controle. O Sender mantém
o barramento estável ao longo das quatro fases e aceita um bloco por reset.

[Relatório técnico em LaTeX](docs/relatorio-latex/relatorio.pdf) e
[versão resumida](docs/relatorio.pdf).

O [enunciado do trabalho](docs/enunciado/ENGG56%20-%20Trabalho%202026-2.pdf) e o
[guia de utilização da VM](docs/enunciado/Guia%20de%20Utiliza%C3%A7%C3%A3o.pdf)
fornecidos pelo professor estão em `docs/enunciado/`.

## Execução na VM da disciplina

Execute na raiz do projeto, dentro da VM.

```sh
make sim
make synth
make physical PLATFORM=nangate45
make physical PLATFORM=sky130hd
```

O Icarus Verilog grava o VCD em `build/asic_handshake.vcd`. O Yosys grava a
netlist genérica em `build/asic_handshake_generic.v`. O OpenROAD grava os
layouts e relatórios em `build/physical/`.

O testbench também roda pelo `Makefile.simulation` do exemplo da disciplina.
Sem o argumento `+vcd=<arquivo>`, o VCD é gravado como `asic_handshake.vcd` no
diretório corrente.

Para recompilar o relatório, rode `latexmk -pdf relatorio.tex` em
`docs/relatorio-latex/` com abnTeX2, siunitx e Babel para português instalados.

## Integrantes

- Alex Lira
- Alisson Vasconcellos
- Igor Gomes
