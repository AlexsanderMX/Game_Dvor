# ДВОР — Pátio V11.13

## Correção da entrada 3 / acesso à rota da missão
- Causa confirmada: `buildingEastWest()` criava uma parede transversal `worldBox(.18, hallH, c.zWidth, ...)` no final do corredor, exatamente no eixo da passagem.
- A mesma rotina adicionava `pushAABB()` no mesmo ponto, criando um bloqueio físico invisível.
- Removidos os dois elementos.
- Mantidas as paredes laterais contínuas, o forro, o piso e a luminária.
- O corredor agora atravessa o volume do bloco e fica aberto na fachada oposta.
- As posições das tarefas do vestíbulo (brinquedo, fotografia, desenho e arquivo) foram preservadas.
- Porta externa e interação E foram preservadas.

## Validação
- `node --check` e verificação do inicializador Bash.
- Verificação estática confirma ausência da parede transversal e do colisor terminal, presença dos dois muros laterais e do piso do vestíbulo.
- Teste WebGL visual não disponível neste ambiente.
