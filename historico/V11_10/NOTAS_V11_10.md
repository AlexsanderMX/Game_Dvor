# ДВОР — Pátio V11.10

## Correções de cenário

- Porta externa do Bloco 3 reposicionada para a face externa da fachada. A moldura agora se encontra com a alvenaria no plano correto; a folha tem altura compatível com o vão e continua interativa.
- Porta interna do vestíbulo encostada à face interna da parede de fundo, com folha de 2,46 m e batente/verga contínuos. O vão superior que parecia uma falha de construção foi fechado.
- Removido o piso duplicado que coincidia com o piso do vestíbulo. A área agora tem uma única laje de 6 cm de espessura, com topo a 6 cm do terreno; a verga da porta do apartamento 47 começa no topo da folha e a porta externa do Bloco 3 tem folga superior de 1 cm.
- Porta do apartamento 47 reconstruída especificamente para o vão existente: folha de 1,56 × 2,32 m, batentes embutidos, soleira baixa e placa esmaltada pequena com o número 47. Removida a marquise exagerada, a caixa de correio genérica e a placa grande “КВАРТИРА 47”.
- Quadro do vestíbulo trocado por uma fotografia de aparência analógica, com moldura, vidro e fixações. O desenho infantil foi redesenhado e colocado em moldura.
- Placas do Bloco 3 e do arquivo reduzidas e reposicionadas. O armário agora usa uma pequena placa esmaltada “АРХИВ”.

## Modelos externos gratuitos

Integração de dois recursos 3D CC0 da Tevy:
- Park Bench — banco de madeira envelhecida com ripas e laterais de ferro fundido.
- Playground Seesaw — gangorra de duas posições, com peça móvel identificada como `seesaw`.

O jogo procura primeiro `modelos/props/*.glb` e, caso não estejam instalados, tenta as URLs fixadas da Tevy. Execute `./baixar_modelos_3d.sh` para baixar os arquivos localmente e conferir o SHA-256. Os modelos procedurais continuam somente como fallback, não como substituição principal quando o GLB carrega.

## Compatibilidade

- Preservada a chave de salvamento e o fluxo de jogo existente.
- A abertura da porta do apartamento 47 continua ligada à chave 47.
- A porta externa do Bloco 3 continua acionada por E.
- Os modelos externos usam o GLTFLoader já presente no projeto.


## Correção V11.10 — erro `frameEdge is not defined`

A moldura da fotografia e a moldura do desenho infantil usavam `frameEdge`, variável declarada apenas dentro de `addApartment47Door()`. Como esses elementos são montados fora dessa função, o navegador lançava `ReferenceError` durante a inicialização da cena. Foi criado o material compartilhado `decorFrameEdge` no escopo principal da cena e as duas referências externas foram apontadas para ele. A variável local `frameEdge` da porta 47 foi preservada para os batentes dessa porta.
