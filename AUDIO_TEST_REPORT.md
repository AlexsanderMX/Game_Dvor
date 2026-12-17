# AUDIO TEST REPORT — ДВОР V11.36

## Testes executados no pacote V11.36

- JavaScript inline extraído do HTML validado com `node --check`.
- Inicializador Bash validado com `bash -n`; bloco Python embutido também compilado.
- 25 caminhos de áudio declarados em `AUDIO_FILES` conferidos e respondendo HTTP 200 no servidor local.
- Todos os 25 OGGs passaram por `ffprobe` e por decodificação integral com FFmpeg.
- Oito ambiências OGG regeneradas para 24 kHz estéreo; as demais faixas e efeitos mantêm os formatos originais. Os oito masters WAV de ambiente foram regenerados como PCM estéreo 16-bit a 24 kHz; os demais masters foram preservados.
- IDs HTML únicos; controles `cfgVolMusic`, `cfgMusicDown`, `cfgMusicUp`, `cfgMusicMute` e `cfgMusicValue` encontrados.
- Teste unitário JavaScript confirmou que `musicMuted` zera apenas o barramento da música e não altera os barramentos de ambiente ou efeitos.
- Comparação espectral do arquivo externo demonstrou redução de aproximadamente 89,5% no RMS do componente lateral L/R, mantendo o corpo mono do vento.
- Nenhum recurso de fala foi adicionado. Rádio e fita continuam apenas com efeitos não verbais.
- Integridade do pacote ZIP verificada após a montagem.

## Testes que não puderam ser executados

- A navegação do Chromium headless foi bloqueada pelo ambiente (`ERR_BLOCKED_BY_ADMINISTRATOR`), portanto não foi possível executar a interação gráfica com os controles nesta sessão.
- Não foi feita audição subjetiva de toda a campanha em fones/alto-falantes. A decodificação técnica foi verificada, mas o conforto da mixagem deve ser confirmado pelo jogador.
- Não foi possível testar a persistência real de configurações via interface gráfica; a compatibilidade foi conferida estaticamente e a função de mixagem foi coberta por teste unitário.

## Como conferir no jogo

1. Extraia o pacote em uma pasta nova e execute `./INICIAR_DVOR_V11_36.sh`.
2. Clique no menu para autorizar o AudioContext.
3. Entre no pátio e confira o vento noturno; não deve existir um hiss estéreo contínuo.
4. Abra Configurações → Áudio. Use o slider ou − / + para mudar a música.
5. Marque “Silenciar somente a música”: a música deve parar, mas vento, ambiente e efeitos precisam continuar.
6. Feche e reabra as configurações; o nível e o mute da música devem permanecer salvos.
7. O checkbox “Silenciar tudo” continua sendo o mute global separado.
