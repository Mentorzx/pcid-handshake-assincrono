# Handshake assíncrono em SystemVerilog

Trabalho de Projeto de Circuitos Integrados Digitais (PCID, ENGG56) da UFBA,
com o professor Wagner Luiz Alves de Oliveira, no semestre 2026.2.

## Integrantes

- Alex Lira
- Alisson Vasconcellos
- Igor

O circuito recebe 16 palavras de 16 bits no domínio de `CLK_A` e as entrega
na mesma ordem no domínio de `CLK_B`. A transferência usa um handshake
REQ/ACK de quatro fases. Cada sinal de controle passa por dois estágios de
sincronização, e o barramento permanece estável durante o ciclo de handshake.

O testbench verifica a ordem das palavras, as pausas na entrada, as esperas
na saída e os resets durante a transferência.

## Execução na VM da disciplina

Na pasta com os arquivos do projeto, use as ferramentas instaladas na VM.

```sh
make sim
make synth
make physical PLATFORM=nangate45
make physical PLATFORM=sky130hd
```

`make sim` usa Icarus Verilog e grava o VCD em `build/asic_handshake.vcd`.
`make synth` usa Yosys. O fluxo físico com OpenROAD grava os layouts GDS e
os relatórios em `build/physical/`.
