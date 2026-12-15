# ДВОР — Pátio · Auditoria V11.4

## Escopo

Revisão incremental a partir da V11.3, preservando campanha, mapa, iluminação, menu,
configurações, sistema de salvamento e progressão narrativa.

## Causas confirmadas e correções

### 1. Objeto preto projetado para fora da parede da guarita

A construção da janela de atendimento da guarita já havia sido refeita com quatro
segmentos de parede, caixilho, peitoril, vidro fosco e montante central. Entretanto,
uma instrução antiga permanecia abaixo do novo conjunto:

```js
groupBox(booth, 1.26, 1.0, .08, ..., 1.60, 1.78, -.30);
```

A dimensão de 1,26 m estava no eixo X, atravessando a parede lateral e avançando
para dentro e para fora da guarita. Essa era a geometria órfã responsável pela
placa/volume escuro que parecia sair da parede. A instrução foi removida; não foi
apenas ocultada. O vidro e o montante corretos receberam nomes próprios para
facilitar futuras inspeções.

### 2. Folha da porta externa do Bloco 3

A folha abria com 1,18 radianos (aprox. 67,6°), deixando-a diagonal no campo de
passagem. Agora abre a 90° e fica paralela à parede lateral do vestíbulo. A OBB da
folha é criada nos dois estados: fechada, alinhada ao plano da porta; aberta,
alinhada ao corredor. Assim não fica uma folha visível sem colisão.

### 3. Vestíbulo e comentários antigos

Os comentários que ainda chamavam o vão de “abertura para escadas” foram atualizados
para descrevê-lo como vestíbulo térreo. O corredor mantém as paredes laterais contínuas,
piso e porta interna. As escadas órfãs da região continuam removidas; escadas funcionais
em outras partes do mapa não foram tocadas.

## Integridade preservada

- Chaves de armazenamento e formato de save não foram alterados.
- IDs de campanha, tarefas e progressão narrativa não foram alterados.
- Parâmetros globais de lua, neblina, luz ambiente e renderização não foram alterados.
- Configurações do jogador e idioma PT-BR foram preservados.

## Verificações realizadas

- `node --check` sobre o script principal extraído do HTML: aprovado.
- 101 IDs HTML encontrados; nenhum ID duplicado.
- Sete referências `$()` sem ID literal correspondem a elementos criados dinamicamente
  pelo código do menu/slots; não são IDs estáticos omitidos.
- Contagem da antiga geometria `groupBox(booth,1.26,1.0,.08,...)`: zero.
- Ângulo de abertura da porta: 90°.
- Colisor OBB: calculado para os estados aberto e fechado.
- Nenhuma mudança nos parâmetros globais de iluminação.
- Inicializador: `bash -n` aprovado.
- Pacote ZIP: teste de integridade aprovado.

## Limitação importante

Não foi possível concluir uma inspeção visual WebGL real nesta sessão. O teste de
Chromium headless com Three.js simulado não terminou dentro do limite do ambiente e
foi interrompido; por isso não é contado como aprovado. As correções acima foram
verificadas no código, por análise geométrica e por checagens estáticas, mas a
aparência final e todas as colisões ainda precisam ser conferidas no navegador do
usuário com Three.js/WebGL real.

Nenhum novo modelo externo foi baixado ou instalado nesta revisão.
