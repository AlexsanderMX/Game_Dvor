# NARRATIVE CHANGELOG — ДВОР V11.33

## Base
- Projeto de origem: V11.31 Narrative Reconstruction.
- Tecnologia preservada: JavaScript + Three.js r128.
- HTML principal: `DVOR_Patio_V11_32_PTBR.html`.

## Expansão narrativa
- Ampliação do arquivo de 10 para 21 documentos narrativos.
- Introdução contextual de Pavel Andreyevich Lebedev (manutenção térmica) e Vera Arkadyevna Sidorova (cadastro), sem atribuir idades ou fatos biográficos não documentados.
- Desenvolvimento da relação cotidiana entre Anya, Elena, Mikhail e Orlova: chá, horários de trabalho, ajuda entre vizinhos e o carrinho reparado.
- Expansão da noite de 14/02/1981 com três fontes técnicas distintas: relatório de aquecimento, lista de evacuação, livro do portão e caderno de manutenção.
- Novas fontes pessoais: carta de Elena, declaração ampliada de Orlova e nota de Mikhail.
- Novas fontes administrativas: ordem de serviço de 1994, leituras do medidor, nota de Vera e protocolo de chaves.
- Novas fontes de recorrência: escalas anuais, registro de interfone, envelope devolvido, transcrição da fita e memorando de encerramento.

## Nova mecânica narrativa
- Terminal CRT recebeu o Dossiê 47, com cinco linhas de cruzamento: identidade, noite/contagem, testemunhos, administração e repetição.
- Cada linha distingue fatos documentais de limites e interpretações.
- Após a duplicata carbonada, o jogador pode anexar o cruzamento ao livro de ocorrências.
- O registro de cruzamento é único, aparece no diário, é salvo e influencia a ligação e o texto do final.
- A escolha final continua sendo retificar o desaparecimento ou manter a transferência; não foi criada uma terceira explicação artificial.

## Preservação e compatibilidade
- Cinco rondas, IDs e coordenadas das tarefas existentes preservados.
- Nenhuma missão ou interação anterior removida.
- Chave e versão de save (`dvor.block17.saves.v1`, `SAVE_VERSION=1`) mantidas.
- O novo campo `flags.casefileReviewed` é opcional; saves antigos carregam com valor `false`.
- Entrada oeste da sala das xícaras, janela quebrada e 42 fragmentos do apartamento 47, janelas dos demais prédios e assets anteriores preservados.
- Perfis gráficos, otimizações V11.28–V11.30, áudio e iluminação preservados.

## Limites
- Não foram criados novos modelos 3D, animações, vozes ou gravações humanas.
- Não houve reconstrução geométrica dos prédios.
- Não houve campanha completa no Chromium nesta sessão; os testes de gameplay e de save precisam ser feitos no equipamento-alvo.

## Expansão V11.33 — narrativa aprofundada
- Corpus ampliado de 21 para 32 documentos progressivos.
- Novas fontes aprofundam a rotina de Elena e Anya, o papel comunitário de Orlova, o limite da hipótese técnica de Pavel, a tentativa de reabertura de Vera e a pressão dos moradores.
- Dossiê 47 expandido de cinco para nove grupos de evidência.
- Adicionada Linha do Tempo da ocorrência 47, com nove marcos que revelam fontes e leitura progressivamente.
- O jogador pode anexar a cronologia ao diário; `timelineReviewed` é salvo/restaurado como booleano opcional.
- Ligação e texto dos dois finais ganham uma consequência caso a cronologia seja anexada.
- Cinco rondas, 17 tarefas, IDs e coordenadas permanecem inalterados.
