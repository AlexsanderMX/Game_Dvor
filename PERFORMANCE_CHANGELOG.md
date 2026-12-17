# Changelog de performance — V11.30

- Corrigido o custo residual de sombras do perfil Econômico: nenhum mapa de sombra dinâmico é renderizado neste perfil.
- Sombra da lanterna passa a depender do estado da lanterna nos perfis Médio/Alto.
- Preferência WebGL alterada de `low-power` para `high-performance`.
- Renderizações do mundo são suspensas durante estados congelados, com um frame ao entrar em cada estado; simulação e render em tempo real continuam no gameplay.
- Diagnóstico Ctrl+F3 ampliado com GPU/renderer, software rendering provável, limite de textura e contagem de meshes/casters/receivers.
- Nenhuma geometria, missão, personagem, objeto narrativo ou recurso de jogo removido.
