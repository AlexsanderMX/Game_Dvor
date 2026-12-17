# Créditos de recursos — ДВОР V11.31 (base de assets herdada da V11.30)

## Novos modelos 3D

| Recurso | Origem | Licença | Uso |
|---|---|---|---|
| Park Bench | [Tevy — Park Bench](https://tevy.dev/models/park-bench) | CC0 1.0 | Substitui os bancos procedurais do pátio e do vestíbulo. GLB LOD0, versão 1, 3.512 triângulos, dimensões publicadas de 1,8 × 0,918 × 0,684 m. |
| Playground Seesaw | [Tevy — Playground Seesaw](https://tevy.dev/models/playground-seesaw) | CC0 1.0 | Substitui a gangorra procedural. GLB LOD0, versão 1, 808 triângulos, dimensões publicadas de 3,138 × 1,155 × 0,5 m; parte móvel chamada `seesaw`. |

Os arquivos são baixados por `baixar_modelos_3d.sh` para `modelos/props/`. O script confere SHA-256 antes de aceitar os arquivos. Também há carregamento remoto como segunda opção. A cópia binária dos modelos não foi incluída no ZIP desta compilação porque o ambiente de construção não conseguiu acessar os servidores externos para baixar os GLB; os links e o instalador estão incluídos.

## Recursos já existentes

- Three.js r128 — MIT License.
- Soviet Panel Apartment Block, Realistic Little Girl, Green Metal Dumpster e Trash Bag — fontes Mint indicadas nos créditos do jogo; o projeto original os declara CC0.
- Texturas: Poly Haven e ambientCG — CC0.
- Quaternius — Quaternius Asset License; uso permitido em jogos e projetos pessoais/comerciais, sem necessidade de crédito, observada a restrição de redistribuir o asset isolado.

## Correção de arquitetura V11.20

Nenhum asset externo novo foi incorporado nesta correção. A porta falsa no fundo do vestíbulo e o painel de parede que a preenchia foram removidos; a única folha funcional fica no vão da fachada.

## V11.14 — imagem adicional
- `assets/elena_anya_home_1981.jpg` — fotografia ficcional original gerada especificamente para ДВОР: Elena e Anya sentadas no interior do apartamento, com aparência de fotografia analógica do início dos anos 1980. Não é um asset de terceiros.


## Sala de energia V11.15
A sala técnica, o quadro de distribuição, gerador e transformador foram modelados proceduralmente no código do jogo para esta versão; não são assets externos.

## Áudio original — V11.34

Todas as faixas e efeitos em `assets/audio/` foram sintetizados originalmente para ДВОР a partir de osciladores, ruído filtrado, envelopes e ressonâncias. Não foram utilizados samples de terceiros. Os OGG são recursos de runtime e os WAV em `assets/audio/master/` são os masters PCM. Ferramentas utilizadas no processo de autoria: Python, NumPy, SciPy e FFmpeg/libvorbis; não são dependências do jogo em execução.


## V11.36 — ambiências revistas

As oito ambiências foram sintetizadas proceduralmente para este projeto, sem samples de terceiros. O vento externo e as texturas de ambiente foram gerados com ruído filtrado de baixa/média frequência, envelopes de rajada e estéreo derivado do próprio sinal, sem camada lateral de ruído branco independente. Não há vozes, falas ou vocais.
