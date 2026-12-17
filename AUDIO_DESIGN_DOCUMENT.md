# ДВОР — AUDIO DESIGN DOCUMENT (V11.36)

## Direção sonora

A identidade sonora de ДВОР é instrumental, fria, melancólica, minimalista e baseada em ambientes físicos. A música não deve ocupar continuamente o primeiro plano. Os ambientes do Bloco 17 são a camada principal; música e sinais entram em volumes contidos e com transições graduais.

**Política de conteúdo:** não existem diálogos, narração, conversas, falas de rádio, sussurros compreensíveis, vocais cantados ou amostras de pessoas falando. O rádio e a fita utilizam apenas ruído, estática e sinais tonais sem linguagem. O efeito chamado anteriormente `positionalWhisper` foi substituído por `positionalSignal`, um sinal harmônico não vocal.

Todos os arquivos desta versão foram sintetizados originalmente para ДВОР por osciladores, ruído filtrado, envelopes e ressonâncias. Não são samples de jogos, filmes, artistas ou bibliotecas externas. Os WAV em `assets/audio/master/` são masters PCM; os OGG em `music/`, `ambience/` e `sfx/` são cópias otimizadas para reprodução.

## Biblioteca musical

| Arquivo | Duração aproximada | Uso |
|---|---:|---|
| `music_menu.ogg` | 35 s | Menu; drone grave e notas ressonantes espaçadas. |
| `music_exploration.ogg` | 33 s | Primeira ronda; cama instrumental quase imperceptível. |
| `music_investigation.ogg` | 33 s | Investigação; notas isoladas e harmonia suspensa. |
| `music_tension.ogg` | 33 s | Rondas de presença e investigação tardia; batimentos dissonantes lentos. |
| `music_ending.ogg` | 41 s | Encerramento; motivo tonal mais emocional, sem resolução triunfal. |

A música é selecionada pelo estado do jogo e pela ronda. No menu toca a faixa do menu; na partida, a faixa evolui da exploração à investigação e à tensão; no estado final, entra a composição de encerramento. Entrar no arquivo ou no apartamento 47 antes da terceira ronda antecipa discretamente a camada de investigação.

## Ambiências por espaço

| Arquivo | Região aproximada / caráter |
|---|---|
| `ambience_exterior.ogg` | Pátio externo: vento filtrado, deriva grave e ruído distante. |
| `ambience_corridor.ogg` | Corredores: ressonância curta, ventilação e pequenos ruídos de tubulação. |
| `ambience_guard_booth.ogg` | Guarita: transformador, ventilação e zumbido de CRT. |
| `ambience_playground.ogg` | Parquinho: vento e rangido metálico ocasional, sem susto constante. |
| `ambience_boiler_room.ogg` | Aquecimento: motor grave, pressão e impactos de canos. |
| `ambience_electrical_room.ogg` | Energia: harmônicos de transformador e zumbido elétrico. |
| `ambience_archive.ogg` | Arquivo: ar parado, ruído muito discreto e papel distante. |
| `ambience_apartment_47.ogg` | Apartamento 47: silêncio denso e rangidos de madeira espaçados. |

A região acústica é escolhida por proximidade das coordenadas dos ambientes já existentes. Uma única ambiência principal toca por vez e as transições usam crossfade de aproximadamente 4,8 segundos. As regiões intermediárias usam a ambiência de corredor; o restante do pátio usa a ambiência exterior.

## Efeitos sonoros

| Arquivo | Aplicação |
|---|---|
| `footstep_snow.ogg` | Passos no pátio e no parquinho. |
| `footstep_concrete.ogg` | Passos em corredores e arquivo. |
| `footstep_wood.ogg` | Passos na guarita e apartamento. |
| `footstep_metal.ogg` | Passos nas salas técnicas. |
| `swing_creak.ogg` | Rangido espacial do balanço. |
| `pipe_knock.ogg` | Impacto curto de tubulação; integra a textura da sala de aquecimento e toca espacialmente na interação do registro de Orlova. |
| `radio_static.ogg` | Estática não verbal do rádio da guarita. |
| `tape_hiss.ogg` | Hiss magnético não verbal da fita de Elena. |
| `door_creak.ogg` | Rangido de porta durante a interação da entrada do bloco 3. |
| `telephone_ring.ogg` | Toque do telefone da guarita. |
| `crt_power_tick.ogg` | Clique elétrico curto ao ligar/consultar o computador e durante a interação de energia. |
| `three_pulse_signal.ogg` | Sinal harmônico de três pulsos, sem fala ou formantes vocais. |

Os passos são selecionados pela zona, recebem uma pequena variação de velocidade de reprodução para evitar repetições idênticas e só são chamados pelo sistema de movimento quando há deslocamento real. Os efeitos do balanço, telefone, rádio e sinal são posicionados no mundo usando PannerNode.

## Implementação Web Audio API

- O `AudioContext` é criado após interação válida do usuário, respeitando políticas de autoplay.
- A biblioteca OGG é carregada de `assets/audio/` via `fetch` e decodificada para `AudioBuffer`.
- Música e ambiências usam `AudioBufferSourceNode` em loop, com `GainNode` próprio e crossfade entre fontes.
- Sons posicionais usam `PannerNode` em modo HRTF, distância inversa, atenuação e localização no plano X/Z do mundo.
- `AudioListener` acompanha posição e orientação da câmera.
- Fontes posicionais enviam uma parcela discreta para um `ConvolverNode` com resposta impulsiva sintética curta; a quantidade de reflexões varia por zona (pátio, corredor, guarita, salas técnicas, arquivo e apartamento).
- O ruído-base curto é mantido como fallback para os sons de interface/tique de digitação quando um recurso opcional não está disponível.
- Os buffers são carregados uma vez e reutilizados; novas fontes são criadas apenas para eventos one-shot.
- A atualização da região sonora é limitada por intervalo de 550 ms, não executada como cálculo completo em todos os frames.

## Mixagem e configurações

Os canais independentes são: geral, música, efeitos, ambiente, áudio posicional 3D, sinais sem voz e interface. As configurações são persistidas na estrutura existente. Para compatibilidade com preferências antigas, o volume salvo na chave legada `audio.voices` é copiado para `audio.signals` quando não existe um valor novo; não é criado um canal de voz nem reproduzido conteúdo falado.

Níveis das faixas são deliberadamente conservadores. O volume final continua sob controle do jogador por slider e botões de ajuste − / + em passos de 10%. O checkbox “Silenciar somente a música” controla apenas o barramento `music` e mantém vento, ambiências e efeitos audíveis. O mute geral atua no barramento master; a pausa do jogo silencia os barramentos sem destruir os buffers em memória.

## Posicionamento aproximado das zonas

- Guarita: retângulo da guarita existente ao redor de (-8, 22).
- Parquinho: (-6, -2).
- Sala de aquecimento: (-36, 12.5).
- Sala de energia: (30, -30).
- Arquivo: (43.57, -6.59).
- Apartamento 47: (-16, 39).
- Faixas de proximidade ao redor desses pontos: corredor.
- Demais regiões: exterior.

As coordenadas são referências sonoras de zona; não alteram geometria, colisões ou gameplay.

## Licenças e créditos

- Áudio: síntese original procedural para ДВОР, sem samples de terceiros.
- Formato de distribuição: Ogg Vorbis (arquivos de reprodução); WAV PCM (masters).
- Ferramentas de geração: Python, NumPy, SciPy e FFmpeg/libvorbis no processo de autoria; não são dependências de execução do jogo.
- Dependência de runtime: Web Audio API nativa do navegador.


## Revisão de mixagem V11.36

A paisagem externa utiliza vento de inverno processado em camadas de baixa e média frequência, com rajadas lentas e transições contínuas. As ambiências não contêm camada estéreo de ruído branco. O estéreo é derivado de uma pequena diferença temporal do próprio sinal, evitando o chiado lateral da geração anterior.

A música é uma camada de apoio, com níveis de reprodução reduzidos. Em CONFIGURAÇÕES → ÁUDIO, o jogador pode ajustar o volume pelo slider ou pelos botões − / + (10% por toque), e marcar “Silenciar somente a música”. Esse mute atua exclusivamente no bus `music`; vento, ambiências, efeitos, rádio e sons posicionais continuam sujeitos aos seus próprios controles. “Silenciar tudo” continua como controle global separado.
