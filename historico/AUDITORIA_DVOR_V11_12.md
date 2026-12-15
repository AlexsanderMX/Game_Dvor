# Auditoria — ДВОР V11.12

## Verificações estáticas
- `speechSynthesis` / `SpeechSynthesisUtterance`: removidos do HTML principal.
- `scareKick`: removido do cálculo de câmera.
- Evento da aparição: sem snap, expansão, impacto sonoro ou interferência.
- Fotografia: arquivo local `assets/elena_anya_1980.png` presente.
- A fotografia sintética desenhada por Canvas no vestíbulo foi removida.
- O quadro familiar do apartamento 47 usa a mesma textura fotográfica local.
- Abertura final do corredor foi substituída por parede completa e collider correspondente.
- Ronda 2 e Ronda 5: posições das tarefas verificadas contra as posições dos objetos do corredor e da porta 47.
- IDs HTML serão conferidos sem duplicatas durante o empacotamento.

## Não verificado visualmente
Não foi possível afirmar que a cena WebGL está visualmente perfeita sem executar o jogo no Chromium. A porta que o usuário chama de “porta do café” não está identificada por nome no código-fonte; a busca textual por café/cafe/кофе não encontrou objeto ou sala correspondente. Não foi removida outra parede por suposição.

## Resultado reproduzível
- `node --check /tmp/dvor_inline_0.js`: aprovado.
- `bash -n INICIAR_DVOR_V11_12.sh`: aprovado.
- `bash -n baixar_modelos_3d.sh`: aprovado.
- HTML parseado: 105 IDs, zero duplicatas.
- HTTP GET do HTML: 200 OK.
- HTTP GET da foto: 200 OK.
- Renderização Chromium/WebGL: não validada; processo apresentou falha EGL/ANGLE antes de renderizar a cena.
