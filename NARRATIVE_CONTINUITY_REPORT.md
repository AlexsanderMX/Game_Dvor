# NARRATIVE CONTINUITY & TEST REPORT — ДВОР V11.33

## Escopo
Validação estática do HTML, corpus narrativo ampliado, cruzamentos de evidência, linha do tempo, estados de salvamento e preservação estrutural. Não equivale a uma campanha completa no navegador.

## Continuidade
- Cinco rondas e os 17 IDs/coordenadas de tarefas da V11.31 permanecem preservados.
- 32 documentos narrativos com IDs únicos e gatilhos dentro dos limites das rondas.
- Nove grupos de evidência e nove marcos cronológicos referenciam documentos existentes.
- A Linha do Tempo esconde a leitura completa do marco até que todas as fontes daquele marco sejam liberadas.
- A cronologia só pode ser anexada após todas as fontes principais estarem disponíveis.
- `timelineReviewed` é booleano opcional; saves anteriores restauram o campo como `false`.
- A chave e `SAVE_VERSION=1` permanecem inalteradas.
- Os dois finais originais permanecem; anexar o dossiê e a cronologia modifica a conversa/registro sem criar um terceiro resultado.

## Verificações previstas/realizadas
- Sintaxe de script inline com `node --check`.
- Sintaxe do inicializador com `bash -n`.
- IDs únicos e fontes existentes em grupos de evidência e linha do tempo.
- Gatilhos documentais dentro das cinco rondas.
- Persistência opcional do novo estado.
- Comparação dos IDs e coordenadas das tarefas V11.31/V11.33.
- Respostas HTTP 200 do HTML e imagens no servidor local.
- Integridade do ZIP com `unzip -t`.

## Testes pendentes
- Campanha completa no Chromium/WebGL.
- Teste manual de todos os desbloqueios e navegação da Linha do Tempo no CRT.
- Carregar um save real V11.31/V11.32 e validar os dois campos opcionais.
- Anexar Dossiê e Linha do Tempo e testar os dois finais.
- Capturas reais de gameplay e inspeção visual.

## Limites
Não foram criados novos modelos de Anya, novas vozes ou novas gravações humanas. Não foram alteradas geometria, iluminação, áudio, colisões ou desempenho. O ambiente headless anterior apresentou falha EGL/ANGLE; validação integral de WebGL permanece pendente.
