# ДВОР — Pátio · V11.8

## Alterações implementadas nesta revisão

- Corrigido o posicionamento da Chave 47: ela agora repousa horizontalmente sobre o tampo do armário de arquivo, com auditoria de apoio ajustada à superfície real.
- Substituído o fallback automotivo de caixas por sedãs procedurais de três volumes, com carroceria chanfrada, teto e pilares, vidros laterais/dianteiro/traseiro, para-choques, grade, faróis, lanternas, placas, espelhos, frisos e rodas detalhadas.
- O modelo opcional `covered_car` deixa de ocultar os quatro veículos; quando instalado, substitui apenas o quarto veículo.
- Implementado manual PT-BR acessível por F1, pelo menu principal e pelo menu de pausa. O conteúdo lista somente controles realmente tratados no jogo.
- Corrigida a indicação falsa de navegação F1–F5 no rodapé do terminal CRT; agora informa somente ESC para sair.
- Implementado um único susto narrativo de Anya: dispara uma vez quando a aparição está próxima e no campo de visão, usa o modelo carregado, impacto sonoro procedural e tremor curto; não causa dano, não bloqueia o jogador e respeita a opção Reduzir tremor. O evento é registrado no livro e persistido no save.
- Diagnóstico de cena ampliado com contagem recursiva de meshes, sedãs, estado do modelo de Anya e estado do evento único.
- Metadados, título, build, inicializador e documentação atualizados para V11.8.

## Base preservada

O projeto continua sendo o jogo ДВОР original, com as cinco rondas, narrativa, menus, configurações, salvamentos, HUD, mapa, inventário, colisões e iluminação existentes. A chave de armazenamento e a versão do formato de save não foram alteradas; o novo campo do susto é opcional para que salvamentos V11.5/V11.6 continuem válidos.

## Limitações e recursos externos

- O ZIP recebido não continha GLB/GLTF, texturas ou áudio locais. Anya, a torre panelki, o contentor e o carro coberto continuam sendo carregados por URLs externas ou pelo script opcional de download.
- Não foi importado um modelo Lada/Moskvich de terceiros: os três veículos descobertos por padrão são sedãs procedurais aprimorados, não modelos de fabricante.
- A aparição de Anya continua dependendo de o GLB remoto responder e do Three.js/GLTFLoader estar disponível. Sem rede, o jogo continua sem mostrar uma silhueta improvisada.
- A qualidade visual final depende do renderizador WebGL real e dos assets remotos.


## Correção crítica da V11.8

- Corrigida a chamada inválida `profile.close()` na função `car()`. Como `profile` é uma instância de `THREE.Shape`, o fechamento correto do contorno é `profile.closePath()`. A chamada anterior lançava `TypeError: profile.close is not a function` e abortava a montagem da cena ao criar os carros.
- Não foi alterada a geometria ou a lógica de gameplay dos demais sistemas nesta correção.
