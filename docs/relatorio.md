---
title: Sistema de comunicação com handshake assíncrono
subtitle: Universidade Federal da Bahia · ENGG56 · 2026.2
lang: pt-BR
papersize: a4
geometry: margin=23mm
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
---

# Resumo

O circuito recebe um bloco de 16 palavras de 16 bits no domínio `CLK_A`, transfere cada palavra por um handshake `REQ`/`ACK` de quatro fases e disponibiliza o bloco na mesma ordem no domínio `CLK_B`. Cada controle cruza a fronteira por um sincronizador de dois estágios. Os dados são lançados um ciclo antes da requisição e permanecem estáveis durante a transferência. As três configurações de clock simuladas completaram o bloco e passaram em sete verificações de reset por execução. A síntese lógica genérica produziu 1.735 células, entre elas os 512 flip-flops dos dois bancos de palavras.

# Arquitetura e interfaces

O módulo de topo `asic_handshake` reúne o Sender, o Receiver, dois sincronizadores `cdc_sync` e dois sincronizadores `reset_sync` em um único circuito integrado. Os dois domínios operam por borda de subida, com frequências independentes e sem relação fixa de fase. Cada banco interno tem 16 endereços de 16 bits. Os quatro índices do projeto têm 4 bits e `LAST_WORD` vale 15. Essas dimensões são fixas no RTL. O circuito processa um bloco por reset.

![Diagrama de blocos com os domínios de clock, o barramento interno e os sincronizadores. Os resets locais também reinicializam o sincronizador de controle do domínio de destino.](arquitetura.png){width=96%}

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

Uma palavra externa é aceita apenas na borda de subida do clock correspondente com `VALID` e `READY` em nível alto. Durante uma espera com `OUT_VALID=1` e `OUT_READY=0`, o índice de saída, `DATA_OUT` e `OUT_VALID` permanecem estáveis. Após a conclusão do bloco, outro reset habilita uma nova captura.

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

### Receiver (`CLK_B`)

| Estado | Ação e transição |
| :---------------------- | :---------------------------------------------------------- |
| `WAIT_REQ_HIGH` | Ao observar `req_b=1`, grava o barramento no banco, ativa `ACK` e avança a `WAIT_REQ_LOW`. Nessa mesma borda, ativa `RX_DONE` se a palavra for a última. |
| `WAIT_REQ_LOW` | Ao observar `req_b=0`, desativa `ACK`. Avança o índice de recepção e volta a `WAIT_REQ_HIGH`, ou vai a `TRANSMIT` se o banco estiver completo. |
| `TRANSMIT` | Ativa `OUT_VALID` e seleciona a palavra indicada pelo índice de saída. Só avança em um aceite. No 16º aceite, ativa `OUT_DONE` e vai a `COMPLETE`. |
| `COMPLETE` | Mantém `RX_DONE` e `OUT_DONE` ativos e `OUT_VALID` inativo até o reset. |

## Reset

A ativação de `RESET` coloca imediatamente os dois estágios de cada `reset_sync` em 1, mesmo com os clocks parados. Após a desativação de `RESET`, um zero entra no primeiro estágio na primeira borda de subida e chega ao segundo estágio na borda seguinte. Isso libera `reset_a` e `reset_b` separadamente em seus respectivos clocks. Os resets locais inicializam controles, índices e sincronizadores de `REQ` e `ACK`. Os bancos de palavras são reescritos a cada bloco. Os estados e índices reiniciados impedem a leitura de posições ainda pertencentes ao bloco anterior.

# Cruzamento de domínios e restrições

Para cada palavra, os pares `(REQ, ACK)` percorrem `00 → 10 → 11 → 01 → 00`. A primeira transição anuncia a palavra registrada. Na segunda, o Receiver captura a palavra e reconhece a requisição. Na terceira, o Sender desativa a requisição. Na quarta, o Receiver desativa o reconhecimento. O Sender só pode substituir `payload` após observar o retorno de `ACK` a zero via `ack_a`.

O barramento segue a estratégia *bundled-data*. O Sender registra `payload` em `LOAD_DATA` e eleva `REQ` na borda seguinte de `CLK_A`. No domínio B, uma borda amostra `REQ` em `meta`, a seguinte propaga a amostra a `settled` (`req_b`) e a FSM só usa a requisição na borda subsequente. Assim, o caminho de dados conta com um ciclo de lançamento antes da requisição e com a janela adicional aberta pelos dois estágios do controle antes da captura. A palavra inteira permanece estável durante essa janela e ao longo do reconhecimento. O reconhecimento faz o trajeto inverso por outro sincronizador de dois estágios.

O arquivo `physical/handshake.sdc` declara `CLK_A` com 10 ns e `CLK_B` com 14 ns, ambos com 50% de ciclo ativo. As entradas síncronas recebem atrasos de 0,1 ns a 1,0 ns e as saídas recebem atrasos de 0 a 1,0 ns, referenciados ao clock da respectiva interface. Estes valores são hipóteses de implementação para o núcleo.

- O `set_false_path` entre domínios atua somente nas entradas do primeiro estágio de `REQ` e `ACK`. Os caminhos entre os estágios no clock receptor continuam sujeitos à análise local.
- O `set_false_path` da porta assíncrona `RESET` isenta os caminhos originados nessa porta. Os caminhos que se originam nos registradores de reset locais ficam fora dessa exceção.
- Os caminhos dos 16 flip-flops de `payload` aos registradores alcançáveis em `CLK_B` têm `set_max_delay` de 14 ns com `-ignore_clock_latency`. A exceção de hold se restringe à mesma origem e ao mesmo destino, pois a janela de estabilidade vem do protocolo. O SDC verifica a presença dos dois primeiros estágios e dos 16 registradores de lançamento esperados na netlist mapeada.

A STA verifica temporização local e o orçamento de atraso do barramento segundo os modelos de biblioteca e as restrições adotadas. Clocks independentes impedem deduzir uma margem de hold relativa dos períodos declarados. A simulação RTL exercita o protocolo e a retenção dos dados nos cenários testados. Metastabilidade, taxa de falha dos sincronizadores e cobertura exaustiva das sequências exigem análise CDC ou verificações adicionais.

# Verificação funcional

O testbench `tb/tb_asic_handshake.sv` verifica conteúdo e ordem das 16 palavras nos aceites de entrada, nos pedidos internos e na saída. Inclui palavras com todos os bits zerados ou ativos, padrões alternados e valores distintos. Os monitores conferem a sequência das quatro fases, a estabilidade de `cdc_data` durante a transferência, o comportamento dos controles sincronizados e o instante de ativação de `RX_DONE` e `OUT_DONE`. A fonte introduz intervalos sem `IN_VALID` e o consumidor introduz esperas na primeira, na sétima e na última palavra. Uma oferta adicional após a conclusão testa se a interface permanece fechada até o reset.

Cada execução verifica sete eventos de reset. O testbench começa pelo reset inicial, interrompe a captura após cinco aceites de entrada, reinicia em cada fase ativa do handshake (`10`, `11` e `01`), reinicia durante a espera da primeira palavra de saída e repete o reset após a conclusão do bloco. Padrões diferentes nos blocos interrompidos tornam observável uma eventual leitura de dados anteriores. Os monitores exigem ativação assíncrona, liberação nos clocks locais após a passagem por dois estágios e retorno das interfaces ao estado inicial.

| Cenário | A / B (ns) | Fase de B (ns) | Entradas / handshakes / saídas | Resets |
| :---------------------- | -----------: | -------------: | ----------------------------: | -----: |
| Nominal | 10 / 14 | 2,3 | 16 / 16 / 16 | 7 |
| Sender mais lento | 17 / 8 | 0,9 | 16 / 16 / 16 | 7 |
| Bordas coincidentes | 10 / 14 | 2,0 | 16 / 16 / 16 | 7 |

As contagens de entrada, handshake e saída correspondem ao bloco concluído em cada execução. As formas de onda do cenário nominal mostram a liberação dos resets locais, os aceites na interface de entrada, quatro transições de um handshake, a retenção da primeira palavra em espera e a ativação de `OUT_DONE` após o último aceite.

![Formas de onda da simulação RTL, com tempos em nanossegundos.](../resultados/simulacao/formas-de-onda.png){width=100%}

# Síntese lógica

O alvo `make synth` sintetiza o topo no Yosys e exporta a netlist genérica em Verilog e JSON. A checagem estrutural `check -assert` registrou zero problemas. A distribuição de `yosys-stat.txt` inclui todas as instâncias da hierarquia.

| Bloco ou conjunto de instâncias | Células genéricas | Flip-flops |
| :------------------------------------------------- | -------------: | -----------: |
| Sender | 854 | 287 |
| Receiver | 873 | 270 |
| Sincronizadores de controle, 2 instâncias | 4 | 4 |
| Sincronizadores de reset, 2 instâncias | 4 | 4 |
| **Total** | **1.735** | **565** |

Cada banco resulta em 256 flip-flops com habilitação (`$_DFFE_PP_`). A netlist usa lógica combinacional para selecionar a palavra de leitura e decodificar o endereço de escrita. Os demais flip-flops incluem `payload`, índices, estados, controles e estágios de sincronização. Comparações com o índice terminal e incrementos aparecem como portas e multiplexadores na netlist. O log `yosys.log` registra a extração das duas FSMs e sua recodificação *one-hot*, com seis bits de estado no Sender e quatro no Receiver nessa etapa de síntese. As 1.170 células combinacionais incluem 151 multiplexadores, 387 portas NAND e 369 portas AND. As contagens descrevem primitivas genéricas do Yosys. Área e temporização dependem do mapeamento e da implementação em cada biblioteca física.

# Implementação física

O mesmo RTL percorreu síntese mapeada, floorplan, rede de alimentação, placement, CTS, roteamento global, roteamento detalhado, preenchimento, extração parasitária e geração do GDS. O fluxo usou OpenROAD `26Q4-518-gbc739caf43`, Yosys `0.68+ a5af9d690` e KLayout `0.30.12` da imagem da disciplina. Os dois projetos adotaram os períodos e atrasos de interface definidos no mesmo SDC. A comparação usa os cantos típicos das bibliotecas fornecidas para cada plataforma.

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
| Maior atraso de chegada do barramento (ns) | 0,2168 | 0,8225 |
| Menor folga do limite de 14 ns do barramento (ns) | +13,7521 | +12,8810 |

A área de células padrão e a utilização são as métricas `finish__design__instance__area__stdcell` e `finish__design__instance__utilization__stdcell`. A área das células de preenchimento fica fora dessa comparação. O Sky130HD ocupa 5,11 vezes a área de células do Nangate45, ainda que use menos instâncias padrão, e tem cerca de duas vezes o comprimento roteado. O tamanho das células, as dimensões do floorplan e o mapeamento diferem entre as bibliotecas. A diferença de área, portanto, não decorre de uma diferença no número de palavras armazenadas. O Nangate45 tem a maior folga de setup e a menor folga de hold, de aproximadamente 1,5 ps. Esse valor positivo é pequeno e se aplica apenas às condições de temporização analisadas.

![Nangate45](../resultados/fisico/nangate45/layout.png){width=47%} ![Sky130HD](../resultados/fisico/sky130hd/layout.png){width=47%}

Layouts finais no OpenROAD. À esquerda, Nangate45 com die de 138,04 × 138,04 µm. À direita, Sky130HD com die de 281,055 × 281,055 µm. Cada imagem foi ajustada à extensão do seu die. O KLayout abriu ambos os GDS com `asic_handshake` como única célula de topo. O pacote inclui GDS, DEF, ODB, SPEF, Verilog mapeado e SDC final para cada plataforma.

## Auditoria pós-roteamento e dificuldades

O relatório `6_cdc_bundled.rpt` confirma caminhos com limite de atraso para todos os 16 registradores de lançamento. A chegada mais crítica vai de `payload[8]` à palavra 14, bit 8, no Nangate45 e de `payload[0]` à palavra 3, bit 0, no Sky130HD. A auditoria encontrou temporização ativa entre os estágios de cada sincronizador e ausência de caminhos de hold entre domínios e de temporização de B para A após as exceções. A advertência de uma entrada sem `input_delay` corresponde à porta `RESET`, cuja origem é assíncrona.

O roteamento do Sky130HD exigiu mais iterações. As violações detectadas pelo roteador caíram de 729 na iteração inicial a zero na sexta iteração de otimização. Para completar a extração do Sky130HD no executor Linux, foi necessário restaurar o arquivo original de regras RCX referenciado pela plataforma. O verificador de equivalência também precisou das bibliotecas de sua instalação original. As verificações de equivalência antes e depois do reparo de CTS e da netlist final contra a referência do fluxo foram concluídas nas duas plataformas. Os logs de roteamento e equivalência acompanham cada layout.

# Conclusão

Os cenários de simulação verificaram a ordem e o conteúdo do bloco, as quatro fases do protocolo, a retenção de dados sob espera e o comportamento do reset durante a operação. O fluxo físico produziu dois layouts com zero violações finais do roteador detalhado e folgas locais positivas nas condições analisadas. A auditoria verificou separadamente o orçamento do barramento e o tratamento dos sincronizadores. Os resultados sustentam a implementação didática no conjunto de restrições adotado. Uma avaliação para fabricação exigiria cobertura adicional de cantos e verificações de sign-off.
