# ДВОР V11.36 — Revisão de áudio e controles de música

## Causa do chiado

A geração anterior das ambiências criava estéreo adicionando ruído branco independente aos canais esquerdo e direito, com filtro passa-baixa até 4 kHz e largura de 0,12. Embora o sinal mono principal fosse relativamente discreto, essa diferença entre canais era percebida como um chiado contínuo e persistente. A guarita ainda continha um tom de 9,4 kHz.

## Correções aplicadas

- Regeneradas as oito ambiências com um campo estéreo derivado do próprio sinal por pequeno atraso entre canais; não há ruído branco independente no canal lateral.
- `ambience_exterior` agora é vento noturno em rajadas lentas, concentrado em graves e médios, com uma ressonância distante suave dos edifícios.
- Ambiências internas foram reequilibradas para cada espaço. O tom agudo de 9,4 kHz da guarita foi removido; o ruído baixo de transformador/CRT permanece.
- Reduzidos os níveis de reprodução das ambiências e da música. As transições usam fades mais longos.
- Mantida a música instrumental original, mas em segundo plano, sem dominar o vento ou os efeitos.
- Configurações → Áudio agora oferece slider de música, botões − / + em passos de 10% e checkbox “Silenciar somente a música”. O mute separado atua apenas no barramento `music`; vento, ambiência, efeitos e sinais continuam ativos.
- A preferência `musicMuted` é persistida em `localStorage`; versões antigas de configurações são normalizadas com `musicMuted=false`. O mute global existente continua independente.

## Correção de personagem e leitura herdada

A V11.36 mantém as correções da V11.35: mapas de textura originais de Anya preservados sem conversão destrutiva em canvas; documentos longos possuem área de rolagem própria e navegação por mouse, toque e teclado.

## Preservação

Narrativa V11.33, cinco rondas, documentos, finais, tarefas, salvamento, mapa, geometria, janela quebrada e fragmentos da missão do apartamento 47, correção da entrada oeste, janelas dos outros edifícios e desempenho da V11.30 foram mantidos. Nenhuma fala, narração, vocal ou faixa de voz foi adicionada.

## Evidência quantitativa do ruído lateral

Comparação do arquivo `ambience_exterior.ogg` antes/depois, medindo RMS do componente lateral `(L-R)/2`:

- V11.35: RMS lateral 0,04579.
- V11.36: RMS lateral 0,00479.
- Redução medida: aproximadamente 89,5%.

O RMS do sinal mono principal permaneceu próximo (0,03407 → 0,03381), preservando o corpo do vento. O nível de reprodução do loop externo foi reduzido de 0,72 para 0,38.

## Limitações

A navegação headless do Chromium foi bloqueada pelo ambiente (`ERR_BLOCKED_BY_ADMINISTRATOR`), portanto os botões não puderam ser testados em interação gráfica real nesta sessão. A lógica de roteamento/mute foi validada por teste unitário JavaScript; a interface foi inspecionada estaticamente. Também não foi possível fazer audição subjetiva com alto-falantes/fones. O teste final de gosto e volume deve ser feito no computador do jogador.
