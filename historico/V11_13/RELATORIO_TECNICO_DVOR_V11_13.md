# Relatório técnico — ДВОР V11.13

## Problema reportado
A imagem enviada mostrava uma parede sólida aparecendo atrás da porta de acesso ao corredor onde ocorrem tarefas da campanha.

## Causa raiz
Em `buildingEastWest()`, o projeto criava uma parede transversal no final do corredor com `worldBox(.18,hallH,c.zWidth,wallMat,endX,hallH/2,c.zCenter)`. A montagem dos colisores também criava um `pushAABB` no mesmo ponto. Assim, apesar de notas anteriores dizerem que a passagem estava livre, a geometria e a colisão continuavam bloqueando o caminho.

## Correção aplicada
Foram removidos a parede transversal e seu colisor. As duas paredes laterais, o forro, o piso do vestíbulo, a luminária, a porta da fachada e os pontos das missões foram preservados. O corredor agora atravessa o edifício e sai pela fachada oposta.

## Testes executados
- Checagem de sintaxe JavaScript com Node.js.
- Checagem de sintaxe Bash.
- Verificação estática das chamadas de geometria e colisão.
- Integridade do ZIP.

## Limitação
Não foi possível executar a cena WebGL no Chromium deste ambiente. Não afirmo aprovação visual; a abertura deve ser confirmada no navegador local.
