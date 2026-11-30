---
title: Sistema de comunicação com handshake assíncrono
subtitle: Universidade Federal da Bahia · ENGG56 · 2026.2
author:
  - Alex Lira
  - Alisson Vasconcellos
  - Igor Gomes
lang: pt-BR
papersize: a4
geometry: margin=23mm
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
---

# Arquitetura e interfaces

O `asic_handshake` recebe 16 palavras de 16 bits em `CLK_A` e as entrega na mesma ordem em `CLK_B`. O Sender e o Receiver têm um banco de 16 palavras cada e usam índices de 4 bits. Cada domínio opera na borda de subida do seu clock. Os clocks têm frequência e fase independentes. O circuito processa um bloco por reset.

![Sender, Receiver e sincronizadores de controle e reset.](arquitetura.png){width=96%}

| Porta | Direção | Domínio | Função |
| :-------------------- | :----------- | :---------- | :-------------------------------------------------- |
| `CLK_A` | Entrada | A | Clock do Sender e da interface de entrada. |
| `CLK_B` | Entrada | B | Clock do Receiver e da interface de saída. |
| `RESET` | Entrada | A e B | Reset comum, ativo em nível alto. |
| `DATA_IN[15:0]` | Entrada | A | Palavra apresentada pela fonte. |
| `IN_VALID` | Entrada | A | Indica validade de `DATA_IN`. |
| `IN_READY` | Saída | A | Indica disponibilidade para capturar uma palavra. |
| `RX_DONE` | Saída | B | Sobe na captura interna da 16ª palavra e permanece alto até o reset. |
| `OUT_READY` | Entrada | B | Indica que o consumidor está pronto para receber a palavra. |
| `DATA_OUT[15:0]` | Saída | B | Palavra de saída. O RTL apresenta zero fora da janela de validade. |
| `OUT_VALID` | Saída | B | Indica validade de `DATA_OUT`. |
| `OUT_DONE` | Saída | B | Sobe após o aceite externo da 16ª palavra e permanece alto até o reset. |

Cada interface externa transfere uma palavra na borda de subida do seu clock quando `VALID` e `READY` estão altos. Com `OUT_VALID=1` e `OUT_READY=0`, o Receiver mantém `DATA_OUT` e `OUT_VALID` até o aceite.

## Máquinas de estados

### Sender (`CLK_A`)

| Estado | Ação e transição |
| :---------------------- | :---------------------------------------------------------- |
| `CAPTURE` | Mantém `IN_READY` ativo fora do reset. Cada aceite grava a palavra e avança o índice de entrada. O 16º aceite leva a `LOAD_DATA`. |
| `LOAD_DATA` | Copia a palavra indicada pelo índice de transferência para `payload` e avança a `ASSERT_REQ`. |
| `ASSERT_REQ` | Eleva `REQ` na borda seguinte de `CLK_A` e avança a `WAIT_ACK_HIGH`. |
| `WAIT_ACK_HIGH` | Ao observar `ack_a=1`, desativa `REQ` e avança a `WAIT_ACK_LOW`. |
| `WAIT_ACK_LOW` | Aguarda `ack_a=0`. Então avança o índice e volta a `LOAD_DATA`, ou vai a `COMPLETE` após a última palavra. |
| `COMPLETE` | Aguarda o próximo reset com `IN_READY` baixo. |

![Diagrama de estados do Sender. `i` é o índice de entrada e `t` o índice de transferência.](fsm_sender.png){width=92%}

### Receiver (`CLK_B`)

| Estado | Ação e transição |
| :---------------------- | :---------------------------------------------------------- |
| `WAIT_REQ_HIGH` | Ao observar `req_b=1`, grava o barramento no banco, ativa `ACK` e avança a `WAIT_REQ_LOW`. Nessa mesma borda, ativa `RX_DONE` se a palavra for a última. |
| `WAIT_REQ_LOW` | Ao observar `req_b=0`, desativa `ACK`. Avança o índice de recepção e volta a `WAIT_REQ_HIGH`, ou vai a `TRANSMIT` se o banco estiver completo. |
| `TRANSMIT` | Ativa `OUT_VALID` e seleciona a palavra indicada pelo índice de saída. Só avança em um aceite. No 16º aceite, ativa `OUT_DONE` e vai a `COMPLETE`. |
| `COMPLETE` | Mantém `RX_DONE` e `OUT_DONE` ativos e `OUT_VALID` inativo até o reset. |

![Diagrama de estados do Receiver. `r` é o índice de recepção e `o` o índice de saída.](fsm_receiver.png){width=82%}

## Reset

Os resets internos `reset_a` e `reset_b` correspondem, respectivamente, aos sinais `reset_sender` e `reset_receiver` do enunciado. `RESET` ativa `reset_a` e `reset_b` de forma assíncrona. Depois que `RESET` baixa, cada reset local é liberado na segunda borda de subida do seu clock. O reset reinicia os controles e os índices. O circuito preenche os bancos novamente antes de liberar a saída.

# Cruzamento de domínios e restrições

Para cada palavra, `(REQ, ACK)` percorre `00 → 10 → 11 → 01 → 00`. No esquema *bundled-data*, o Sender registra `payload` um ciclo de `CLK_A` antes de subir `REQ`. No domínio B, duas bordas propagam `REQ` pelo sincronizador e o Receiver grava o dado na borda seguinte. O Sender mantém `payload` até observar `ack_a` retornar a zero após o reconhecimento.

O arquivo `physical/handshake.sdc` declara `CLK_A` com 10 ns e `CLK_B` com 14 ns, ambos com 50% de ciclo ativo. As entradas síncronas recebem atrasos de 0,1 ns a 1,0 ns e as saídas recebem atrasos de 0 a 1,0 ns, referenciados ao clock da respectiva interface. Estes valores são hipóteses de implementação para o núcleo.

- O `set_false_path` entre domínios atua somente nas entradas do primeiro estágio de `REQ` e `ACK`. Os caminhos entre os estágios no clock receptor continuam sujeitos à análise local.
- O `set_false_path` da porta assíncrona `RESET` isenta os caminhos originados nessa porta. Os caminhos que se originam nos registradores de reset locais ficam fora dessa exceção.
- Os caminhos dos 16 flip-flops de `payload` aos registradores alcançáveis em `CLK_B` têm `set_max_delay` de 14 ns com `-ignore_clock_latency`. A exceção de hold se restringe à mesma origem e ao mesmo destino, pois a janela de estabilidade vem do protocolo. O SDC verifica a presença dos dois primeiros estágios e dos 16 registradores de lançamento esperados na netlist mapeada.

A análise estática de temporização (STA) verifica os caminhos locais e o limite de atraso do barramento. O hold entre domínios depende da janela de estabilidade do protocolo. A taxa de falha por metastabilidade exige uma análise separada.

## Limitações da STA em caminhos CDC

A STA supõe que origem e destino de cada caminho têm uma relação de fase conhecida. Entre `CLK_A` e `CLK_B` essa relação não existe, e a análise fica limitada em cinco pontos:

1. **Metastabilidade.** A STA trata o primeiro estágio dos sincronizadores como um caminho excluído (`set_false_path`). Ela não modela a probabilidade de esse flip-flop ficar metaestável nem o tempo de resolução disponível. A robustez vem da arquitetura: o segundo estágio dá um período inteiro do clock receptor para a resolução. O MTBF pode ser estimado por $\mathrm{MTBF} = e^{t_r/\tau}/(T_0 \cdot f_{clk} \cdot f_{dado})$. Os parâmetros $\tau$ e $T_0$ da biblioteca não fazem parte dos arquivos Liberty usados no fluxo, por isso o cálculo não foi feito.
2. **Barramento *bundled-data*.** O `set_max_delay` de 14 ns limita o atraso de cada bit de `payload` até os registradores de `CLK_B`. A STA, porém, não sabe que a captura só acontece depois da sincronização de `REQ`. Ela não verifica que o atraso do barramento é menor que a latência do controle (pelo menos um período de `CLK_A` mais duas bordas de `CLK_B`, cerca de 38 ns no cenário nominal). Essa propriedade foi garantida pela FSM e conferida na simulação.
3. **Hold entre domínios.** A verificação de hold de `payload` para `CLK_B` foi desativada porque a STA a calcularia com uma relação de fase arbitrária. A estabilidade do dado na borda de captura é garantida pelo protocolo: `payload` não muda entre a subida de `REQ` e a descida de `ACK`. A STA não verifica isso.
4. **Coerência entre bits.** Os 16 bits de `payload` podem chegar ao domínio B em instantes diferentes. A STA não verifica a coerência do conjunto, porque analisa cada caminho de forma isolada. O protocolo resolve isso, já que nenhum bit é capturado enquanto o barramento pode estar mudando.
5. **Exceções erradas passam em silêncio.** Um `set_false_path` amplo demais remove caminhos da análise sem nenhum aviso. Por isso o SDC confere a quantidade de flip-flops de cada exceção, e o `report_cdc.tcl` lista, após o roteamento, os caminhos que ainda são analisados e os que foram excluídos. Mesmo assim, só uma ferramenta de verificação CDC estrutural, indisponível na VM, comprovaria que não existe outro cruzamento sem sincronização.

A simulação também tem limites: o Icarus Verilog não modela metastabilidade, e os três cenários de clock cobrem só algumas relações de fase. A confiança no projeto vem da combinação de arquitetura (protocolo de quatro fases e sincronizadores de dois estágios), simulação com monitores de protocolo e STA dos caminhos locais e do limite do barramento.

# Verificação funcional

O testbench `tb/tb_asic_handshake.sv` compara conteúdo e ordem na entrada, no barramento e na saída. Confere as quatro fases do handshake, a estabilidade de `cdc_data` e as transições de `RX_DONE` e `OUT_DONE`. A fonte intercala pausas, e o consumidor segura `OUT_READY` baixo na primeira, na sétima e na última palavra. Uma oferta adicional após a conclusão verifica que o Sender aguarda outro reset.

Cada execução verifica o reset inicial e reinicia o circuito após cinco entradas, nas fases `10`, `11` e `01`, durante a espera da primeira saída e após a conclusão do bloco. Os monitores verificam a ativação assíncrona e a liberação em duas bordas de cada clock. Os blocos interrompidos usam padrões distintos para detectar dados do bloco anterior.

| Cenário | A / B (ns) | Fase de B (ns) | Entradas / handshakes / saídas | Resets |
| :---------------------- | -----------: | -------------: | ----------------------------: | -----: |
| Nominal | 10 / 14 | 2,3 | 16 / 16 / 16 | 7 |
| Sender mais lento | 17 / 8 | 0,9 | 16 / 16 / 16 | 7 |
| Bordas coincidentes | 10 / 14 | 2,0 | 16 / 16 / 16 | 7 |

As contagens da tabela são do bloco concluído em cada execução.

![Simulação nominal com reset, aceites de entrada e saída, REQ/ACK e espera do consumidor.](../resultados/simulacao/formas-de-onda.png){width=100%}

# Síntese lógica

`make synth` gera a netlist genérica em Verilog e JSON. A checagem `check -assert` do Yosys registrou zero problemas. As contagens vêm de `yosys-stat.txt`.

| Bloco ou conjunto de instâncias | Células genéricas | Flip-flops |
| :------------------------------------------------- | -------------: | -----------: |
| Sender | 854 | 287 |
| Receiver | 873 | 270 |
| Sincronizadores de controle, 2 instâncias | 4 | 4 |
| Sincronizadores de reset, 2 instâncias | 4 | 4 |
| **Total** | **1.735** | **565** |

Cada banco usa 256 flip-flops com habilitação (`$_DFFE_PP_`). Dos demais flip-flops, 16 armazenam `payload`. O log `yosys.log` registra a recodificação *one-hot* das FSMs com seis bits de estado no Sender e quatro no Receiver. Entre as 1.170 células combinacionais, há 151 multiplexadores, 387 NAND e 369 AND.

## Inspeção da netlist genérica

A netlist `asic_handshake_generic.v` preserva a hierarquia, o que permite associar cada flip-flop ao elemento RTL que o originou. A tabela abaixo detalha os 565 flip-flops por tipo de célula genérica.

| Elemento RTL | Célula genérica | Quantidade | Observação |
| :---------------------------------- | :------------- | ---------: | :------------------------------------------------ |
| Bancos `words` (Sender e Receiver) | `$_DFFE_PP_` | 512 | Sem reset, com habilitação de escrita |
| `payload` | `$_DFFE_PP0P_` | 16 | Reset assíncrono para 0, carga em `LOAD_DATA` |
| Índices `input_index` e `transfer_index` | `$_DFFE_PP0P_` | 8 | Contadores de 4 bits com habilitação |
| Índices `receive_index` e `output_index` | `$_DFFE_PP0P_` | 8 | Contadores de 4 bits com habilitação |
| `req`, `ack`, `rx_done`, `out_done` | `$_DFFE_PP0P_` | 4 | Saídas registradas do protocolo |
| Estado do Sender (*one-hot*) | `$_DFF_PP0_` / `$_DFF_PP1_` | 5 / 1 | O bit de `CAPTURE` é inicializado em 1 pelo reset |
| Estado do Receiver (*one-hot*) | `$_DFF_PP0_` / `$_DFF_PP1_` | 2 / 1 | O bit de `COMPLETE` não tem carga e foi removido |
| Sincronizadores de `REQ` e `ACK` | `$_DFF_PP0_` | 4 | `meta` e `settled` em cada instância |
| Sincronizadores de reset | `$_DFF_PP1_` | 4 | Inicializados em 1 pela borda de `RESET` |

**Registradores dos bancos.** O Yosys não inferiu memória (`memories: -`). Cada palavra virou 16 flip-flops `$_DFFE_PP_`, cujo *enable* vem da decodificação do índice de 4 bits combinada com a condição de escrita (`in_valid && in_ready` no Sender e `WAIT_REQ_HIGH && req_sync` no Receiver). A leitura usa árvores de multiplexadores 16:1 por bit. Isso explica a maior parte dos 151 `$_MUX_` e das portas AND/NAND. Os bancos não têm reset porque o controle só lê posições já escritas no bloco atual. Assim se economizam cerca de 512 entradas de reset.

**Contadores.** O passo `ALUMACC` criou quatro células `$alu`, uma por incremento de índice (`sender.sv:46`, `sender.sv:65`, `receiver.sv:52` e `receiver.sv:61`). Depois do `techmap` e do ABC, cada `$alu` de 4 bits virou uma pequena rede de portas simples, que realimenta flip-flops com habilitação. No Receiver aparecem portas XOR/XNOR. No Sender, o ABC reescreveu os incrementos só com NAND, AND e ORNOT. A habilitação vem dos sinais de estado *one-hot*, por exemplo `CAPTURE && in_valid` para `input_index`. O índice só avança quando há aceite ou handshake concluído, como pede a especificação.

**Máquinas de estados.** O `FSM_DETECT` reconheceu `sender.state` e `receiver.state`, e o `FSM_RECODE` trocou a codificação binária do RTL por *one-hot*. O Sender ficou com 6 bits. No Receiver, o bit de `COMPLETE` não alimenta nenhuma saída nem transição, porque `OUT_DONE` já é um registrador próprio, e o otimizador o removeu. Restaram 3 flip-flops de estado. Com o *one-hot*, `IN_READY` e `OUT_VALID` passam a ser um único bit de estado combinado com o reset local. Na netlist, por exemplo, `out_valid = state[1] & ~reset`.

**Sincronizadores.** Os módulos `cdc_sync` e `reset_sync` saem da síntese exatamente como no RTL: dois flip-flops em série, sem lógica combinacional entre eles. Os atributos `keep` e `async_reg` impedem que o otimizador funda ou reestruture esses estágios. Isso também mantém os nomes `u_req.meta` e `u_ack.meta`, que o SDC usa para aplicar as exceções somente ao primeiro estágio. Os sincronizadores de reset usam flip-flops com *preset* (`$_DFF_PP1_`), o que dá a ativação assíncrona e a liberação após duas bordas do clock local.

O mapeamento tecnológico do ORFS substitui essas células genéricas pelas células de cada biblioteca. No Nangate45, por exemplo, `payload` usa `DFFR_X1` e os bancos usam `DFF_X1` com um `MUX2_X1` na entrada para a habilitação. No Sky130HD, os bancos usam diretamente o flip-flop com habilitação `sky130_fd_sc_hd__edfxtp_1`. Isso explica parte da diferença no número de células combinacionais entre as plataformas.

# Implementação física

O OpenROAD Flow Scripts executou a síntese mapeada, o floorplan, o posicionamento, o CTS, o roteamento e a finalização do GDS nas duas plataformas. O fluxo usou OpenROAD `26Q4-518-gbc739caf43`, Yosys `0.68+ a5af9d690` e KLayout `0.30.12` da VM. A comparação usa o mesmo SDC e o canto típico da biblioteca de cada plataforma.

| Métrica após o roteamento | Nangate45 | Sky130HD |
| :---------------------------------------------------- | ------------: | ------------: |
| Área das células padrão (µm²) | 4.975,0 | 25.405,6 |
| Área do núcleo (µm²) | 16.290,6 | 72.958,7 |
| Utilização do núcleo | 30,54% | 34,82% |
| Células padrão | 2.236 | 2.173 |
| Células sequenciais | 565 | 565 |
| Comprimento do roteamento detalhado (µm) | 24.847 | 50.637 |
| Pior folga de setup (ns) | +8,68725 | +7,04085 |
| Pior folga de hold (ns) | +0,00152 | +0,20050 |
| TNS de setup e hold (ns) | 0 / 0 | 0 / 0 |
| Violações finais do roteador detalhado | 0 | 0 |
| Chegada no caminho crítico do barramento (ns) | 0,2168 | 0,8225 |
| Pior folga do barramento para o limite de 14 ns (ns) | +13,7521 | +12,8810 |

O Sky130HD ocupou 5,11 vezes a área de células padrão e precisou de cerca de duas vezes o comprimento de fio do Nangate45. Ambas as versões têm 565 células sequenciais. As áreas e a utilização vêm de `6_report.json` e excluem as células de preenchimento. No Nangate45, a menor folga de hold foi de cerca de 1,5 ps. A avaliação para fabricação exige outros cantos e verificação física além do roteador.

```{=latex}
\noindent\begin{minipage}{\linewidth}
```

![Nangate45](../resultados/fisico/nangate45/layout.png){width=46%} ![Sky130HD](../resultados/fisico/sky130hd/layout.png){width=46%}

Nangate45 à esquerda (138,04 × 138,04 µm) e Sky130HD à direita (281,055 × 281,055 µm). Cada imagem ocupa a extensão do seu die. O KLayout confirmou `asic_handshake` como única célula de topo nos dois GDS.

```{=latex}
\end{minipage}
```

## Auditoria pós-roteamento e dificuldades

O relatório `6_cdc_bundled.rpt` registra caminhos de atraso máximo para os 16 registradores de lançamento. O caminho de menor folga vai de `payload[8]` a `words[14][8]` no Nangate45 e de `payload[0]` a `words[3][0]` no Sky130HD. A auditoria confirmou temporização entre os estágios dos sincronizadores e verificou as exceções de hold entre domínios e de B para A. O aviso de uma entrada sem `input_delay` corresponde ao reset assíncrono.

No Sky130HD, o roteador reduziu as violações de 729 na iteração inicial a zero na iteração 6. Ao copiar o fluxo para o executor Linux, foi preciso incluir o arquivo para o qual apontava o link do modelo RCX do Sky130HD. O Kepler Formal precisou das bibliotecas da VM e confirmou a equivalência das netlists antes e depois do reparo de temporização no CTS e da netlist final com a referência do fluxo nas duas plataformas.
