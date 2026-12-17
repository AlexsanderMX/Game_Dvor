# ДВОР — correção definitiva das placas repetidas V11.45

## Causa identificada

A limpeza V11.43 removeu várias placas de ambiente, mas deixou dois geradores de sinalização física:

1. `addEntrance()` criava uma placa esmaltada acima de cada entrada. Como a função é reutilizada nas fachadas dos blocos, a mesma placa aparecia repetidamente pelo conjunto habitacional.
2. `wallServiceCabinet()` criava uma segunda plaqueta em cada um dos quatro armários elétricos externos.

## Correção

- Removidas as placas esmaltadas repetidas acima de todas as entradas.
- Removidas as plaquetas repetidas dos quatro armários elétricos externos; os armários, conduítes, fixações e sua geometria continuam no cenário.
- Removido o gerador `enamelPlaqueTexture()`, agora sem usos.
- Não foram colocadas novas placas, postes, letreiros ou marcadores físicos no lugar.

## O que permanece

Permanecem apenas inscrições que fazem parte de objetos específicos ou da própria interface: número 47 na porta, identificação de correspondência na caixa de correio, etiqueta do caderno escolar, etiqueta do telefone e identificação incorporada ao quadro de distribuição. O HUD e o mapa `K` continuam sendo a orientação principal. Nenhuma sinalização física de missão foi adicionada.

## Preservação

- O patch altera somente o HTML principal e inclui este relatório/instruções.
- Nenhum áudio, textura, modelo, save, documento narrativo ou arquivo de cenário foi incluído no ZIP.
- O registro `AUDIO_FILES` (5 músicas, 8 ambiências e 13 efeitos) foi verificado e permaneceu idêntico ao da V11.44.
- Nenhum texto narrativo, ID de missão, objetivo, evento, colisão, ronda ou lógica de gameplay foi alterado intencionalmente.
- A estética low-poly/PlayStation 1 e a iluminação não foram modificadas.

## Validação

- Busca estática confirma ausência de `enamelPlaqueTexture` e dos dois meshes de placa repetida.
- Labels integrados a objetos concretos foram conferidos e preservados.
- JavaScript inline validado com `node --check`.
- ZIP validado por CRC.

Não foi possível executar uma partida visual automatizada nesta sessão; a confirmação final da cena deve ser feita no navegador local.
