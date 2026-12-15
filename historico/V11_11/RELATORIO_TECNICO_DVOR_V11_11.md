# Relatório técnico — ДВОР V11.11

## Causa confirmada

A V11.10 ainda criava um segundo conjunto no fundo do vestíbulo do Bloco 3: parede de fechamento, batentes, verga, folha escura com painéis, olho mágico, maçaneta e colisor. Visto a partir da fachada, esse conjunto parecia uma porta instalada diante de uma parede — o defeito mostrado na captura mais recente.

## Correção aplicada

- Removidos os meshes da segunda folha, batentes, painéis, olho mágico e ferragens.
- Removida a parede central que preenchia o vão traseiro.
- Criado um vão livre de 4,35 m × 2,62 m no fundo do vestíbulo, preservando apenas pequenos retornos laterais e uma verga estrutural.
- Ajustados os colisores para bloquear somente os retornos; o centro do vão permanece livre.
- A porta da fachada é agora a única porta funcional do vestíbulo e inicia fechada. Continua interativa com E.
- A folha externa recebeu painéis moldurados e puxador, permanecendo alinhada ao batente.
- O reset da campanha mantém a porta externa fechada.
- Objetivos narrativos, posições dos objetos e porta do apartamento 47 foram preservados.

## Validação executada

- Auditoria estática do construtor do Bloco 3: aprovada.
- Ausência das geometrias da segunda porta no construtor: aprovada.
- Abertura traseira de 4,35 m × 2,62 m e sem parede central: aprovada por inspeção do código.
- Uma única folha externa e estado inicial fechado: aprovado.
- Colisor central da abertura removido; colisões laterais mantidas: aprovado.
- Sintaxe JavaScript (`node --check`): aprovada.
- Sintaxe dos scripts Bash (`bash -n`): aprovada.
- Inicializador e instalador de modelos: sintaxe Bash aprovada.
- Integridade do ZIP: será verificada após empacotamento.

## Limitação

Não foi possível executar a validação visual WebGL/Chromium neste ambiente. A tentativa de iniciar um servidor HTTP local também foi bloqueada pelo ambiente. A correção foi verificada por inspeção estrutural, análise estática, sintaxe de JavaScript e Bash; a aparência final deve ser confirmada no navegador do usuário.
