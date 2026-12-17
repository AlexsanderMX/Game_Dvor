# Relatório de otimização — ДВОР V11.30

## Diagnóstico derivado do código V11.30
- O perfil econômico ainda mantinha `renderer.shadowMap.enabled` e `autoUpdate` ativos por causa da sombra da lanterna, mesmo quando a lanterna estava apagada.
- `spot.castShadow` permanecia ligado no perfil econômico independentemente do estado da lanterna.
- A preferência de contexto WebGL solicitava `low-power`, podendo selecionar um adaptador menos potente em sistemas com mais de uma GPU.
- O loop continuava enviando os dois passes de renderização para o GPU mesmo quando o jogo estava congelado atrás de menu/pausa/terminal/mapa/relógio/manual.
- O painel não indicava o nome do renderer GPU, dificultando distinguir limitação de GPU física de rasterização por software.

## Alterações V11.30
1. Perfil Econômico deixa de executar passes de shadow-map. Luzes, cone da lanterna, fog e materiais permanecem ativos; apenas sombras dinâmicas são omitidas neste perfil.
2. Perfis Médio/Alto mantêm sombras. A sombra da lanterna só é ativada quando a lanterna está ligada.
3. Resolução da sombra da lanterna: 512² em Médio e 1024² em Alto; Econômico não aloca/atualiza mapas de sombra.
4. Contexto WebGL passa a solicitar `powerPreference: high-performance`, mantendo fallback permitido pelo navegador.
5. Enquanto a simulação está congelada por menu/pausa/computador/mapa/relógio/fim/manual, o mundo 3D é renderizado apenas na transição para esse estado, não em todos os `requestAnimationFrame`. O jogo continua renderizando em todos os frames durante `play` e `note`.
6. Painel Ctrl+F3 mostra GPU/renderer detectado, condição de possível software rendering, limite de textura, meshes, casters/receivers, WebGL e draw calls. API de console: `window.__DVOR_PERFORMANCE_DIAGNOSTICS__()`.

## O que não foi alterado
- Conteúdo, geometria de missões, colisores e progressão.
- Entrada oeste da sala das xícaras e sua porta.
- Janela quebrada do apartamento 47 e os 42 fragmentos.
- Janelas dos demais prédios.
- Neve, VHS, fog, iluminação base, som e efeitos narrativos.
- Sistema de salvamento e chaves de campanha.

## Medições
Não foi possível executar benchmark WebGL nesta sessão. A medição de FPS e tempo de renderização precisa ser coletada no Chromium do equipamento-alvo. `RENDER CPU` mede o tempo de submissão das chamadas Three.js no thread JS, não o tempo físico da GPU.
