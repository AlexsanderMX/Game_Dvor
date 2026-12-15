# Relatório técnico — ДВОР V11.19

## Defeito corrigido
A fachada oeste era criada sem `vestibuleOpening`, portanto o construtor `buildingEastWest()` gerava um volume maciço na posição x=-42, cobrindo a entrada da sala de aquecimento onde ficam as xícaras.

## Alterações
- A fachada oeste agora recebe um recorte arquitetônico de 3,48 m para acomodar o nicho da sala.
- A abertura frontal da porta foi definida em 1,68 m, centralizada em z=12,5.
- A profundidade do recuo é 3,05 m, alinhada à geometria existente de `heatCorner`.
- A sala mantém paredes laterais, teto, piso, porta, prateleira, canecas e garrafa térmica.
- Foram adicionados colisores às duas paredes laterais e à parede do fundo da sala, sem colisor atravessando o vão da porta.
- Nenhuma configuração de iluminação global, exposição, filtro VHS ou luz do pátio foi alterada nesta correção.

## Verificações executadas
- `node --check` no JavaScript embutido: aprovado.
- `bash -n INICIAR_DVOR_V11_19.sh`: aprovado.
- Conferência do parâmetro `vestibuleOpening` na fachada oeste: aprovado.
- Conferência dos limites: sala centrada em (-36, 12,5), profundidade 3,05 m para dentro do bloco; abertura frontal de 1,68 m.
- Conferência de integridade do ZIP: registrada após empacotamento.

## Limitação
Não foi possível executar renderização WebGL/headless neste ambiente. A correção foi verificada estruturalmente no código e nas coordenadas, mas a aparência final precisa ser confirmada no Chromium do usuário.
