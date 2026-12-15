# ДВОР — Pátio V11.11

## Correção do acesso do Bloco 3

A V11.10 ainda criava uma segunda porta no fundo do vestíbulo e preenchia o restante do vão com alvenaria. Vista a partir da fachada, essa composição parecia uma porta instalada diante de uma parede — exatamente o defeito apontado nas capturas.

Na V11.11:

- Removida a folha, os painéis, o olho mágico, a maçaneta, a moldura e o colisor da antiga porta interna.
- Removida a parede central que preenchia o vão traseiro.
- Criada uma abertura livre de 4,35 m × 2,62 m no fundo do vestíbulo, com apenas retornos laterais e verga estrutural.
- Mantidas as paredes laterais contínuas e o piso único do corredor.
- Mantida somente uma porta funcional no acesso externo do Bloco 3, instalada dentro do vão da fachada.
- A porta externa inicia fechada, tem painéis e puxador, e abre para dentro com E.
- O corredor fica livre atrás da porta; não existe mais uma parede/porta central fechando a linha de visão.

## Compatibilidade

- Mantidos os objetivos e posições narrativas do vestíbulo.
- Mantida a interação da porta externa pelo comando E.
- Mantida a progressão da campanha e o formato de salvamento.
- A porta do apartamento 47 permanece independente.
- Banco e gangorra continuam com o instalador de modelos CC0 já incluído na V11.10; os binários GLB não são adicionados por esta correção.

## Inicialização

Execute `./INICIAR_DVOR_V11_11.sh`. O servidor usa a porta 8019 para não conflitar com versões anteriores que possam continuar abertas.
