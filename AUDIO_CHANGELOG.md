# AUDIO CHANGELOG — ДВОР V11.36

## V11.35 — Ultra Audio Design

### Adicionado
- Cinco faixas instrumentais originais: menu, exploração, investigação, tensão e encerramento.
- Oito loops ambientais originais específicos para pátio, corredor, guarita, parquinho, aquecimento, energia, arquivo e apartamento 47.
- Efeitos one-shot de passos em quatro superfícies, balanço, canos, rádio, fita, porta, telefone, CRT e sinal harmônico não verbal.
- Masters WAV PCM em `assets/audio/master/` e versões OGG otimizadas para execução.
- Crossfade para música e ambientes.
- `PannerNode` HRTF, `AudioListener` sincronizado à câmera e reflexões curtas via `ConvolverNode` para efeitos posicionais.
- Seleção de passos por região, com leve variação de velocidade por reprodução.
- Impacto posicional de tubulação durante a interação narrativa de Orlova na sala de aquecimento.
- Diagnóstico `window.__DVOR_AUDIO_DIAGNOSTICS__()`.
- Controles separados para música, efeitos, ambiente, áudio posicional, sinais sem voz e interface.

### Alterado
- Substituídos o vento procedural permanente e a tríade de osciladores contínuos por faixas/ambiências próprias.
- Removida a sequência aleatória de tons de rádio que ocorria a cada 6,5–11,5 segundos; o ambiente agora é uma camada contínua de áudio concebida por local.
- Efeitos do balanço, telefone, fita e interferência utilizam os novos arquivos quando carregados.
- O antigo efeito tonal `positionalWhisper` foi renomeado para `positionalSignal` e utiliza som harmônico não vocal.
- O rótulo “Gravações e ruídos” foi substituído por “Sinais e ruídos · sem voz”.
- O volume legado `audio.voices` é migrado para `audio.signals` sem perda de preferência, mas nenhum canal de fala é criado.

### Preservado
- Rondas, tarefas, documentos, eventos narrativos e finais.
- Geometria, edifícios, janelas, entrada oeste e apartamento 47.
- Janela quebrada da missão e seus fragmentos.
- Mapa, inventário, diário, salvamentos e progressão.
- Renderer, perfis gráficos e sistema de desempenho.

### Limites
- Os efeitos posicionais usam HRTF e atenuação por distância; a oclusão acústica por parede ainda não está implementada.
- A biblioteca foi gerada e integrada, mas uma audição manual dentro do jogo e uma campanha completa não puderam ser executadas neste ambiente.


## V11.36 — vento natural e controle independente da música

- Causa do chiado contínuo localizada no gerador estéreo anterior das ambiências: uma camada de ruído aleatório independente era adicionada aos canais L/R até 4 kHz. O som era percebido como hiss constante mesmo quando o conteúdo mono principal era baixo.
- As oito ambiências foram regeneradas sem essa camada de ruído lateral. O estéreo agora usa uma cópia atrasada discreta do próprio som, sem ruído branco independente.
- `ambience_exterior` substituída por vento noturno em rajadas lentas, com energia concentrada em graves e médios, sem hiss de banda larga.
- Ambiências internas reequilibradas; removido o tom agudo de 9,4 kHz da guarita, preservando o zumbido baixo do CRT.
- Níveis dos loops de ambiente e música reduzidos e suavizados por ambiente; música intencionalmente discreta.
- Configurações de música incluem slider, botões +/- em passos de 10% e mute independente. O mute da música não silencia vento, ambiente nem efeitos. Preferência `musicMuted` é persistida e compatível com saves de configurações antigos.
