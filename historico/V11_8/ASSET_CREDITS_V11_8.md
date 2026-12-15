# ДВОР — créditos de recursos · V11.8

Este manifesto distingue dependências efetivamente referenciadas pelo HTML de
bibliotecas pesquisadas mas não baixadas. Os arquivos GLB e texturas remotas não são
redistribuídos neste pacote.

## Dependências referenciadas em runtime

### Three.js r128 e GLTFLoader
- Origem: https://threejs.org/ e distribuição CDN em jsDelivr / cdnjs / unpkg.
- Licença: MIT.
- Uso: renderização WebGL, cenas, geometrias, materiais e carregamento GLTF.
- Estado: carregados por CDN quando há conectividade; não incorporados ao ZIP.

### Poly Haven — Concrete
- Recurso: Concrete, mapas Diffuse, ARM e Normal GL.
- Origem: https://polyhaven.com/a/concrete
- Licença: CC0, conforme a página do asset.
- Uso: carregamento PBR opcional sobre superfícies minerais compatíveis.
- Resolução no carregamento: 1K, 2K ou 4K segundo a preferência de qualidade.
- Estado: o HTML referencia diretamente os arquivos hospedados no CDN Poly Haven;
  os binários não foram baixados para este pacote. Se a rede falhar, permanecem os
  materiais procedurais locais.

## Modelos GLB da base existente

Os seguintes recursos já eram referenciados pela base anterior e continuam opcionais:

| Recurso | Origem referenciada | Estado |
|---|---|---|
| Trash Bag | https://mint.gg/examples/library-imports/trash-bag.glb | GLB remoto opcional; fallback local |
| Green Metal Dumpster | https://cdn.mint.gg/owned-artifacts/ff1b25abc37cfe440878de4a4a06695f2f9c311c59664eb63d0ebc66a59f9b96 | GLB remoto opcional; fallback local |
| Realistic Little Girl | https://cdn.mint.gg/owned-artifacts/780129be86471020f5c88274d8d76abb986b725b581a3cce9be73aa777c3d7f8 | GLB remoto opcional; depende do loader e do rig disponível |
| Soviet Panel Apartment | https://cdn.mint.gg/owned-artifacts/7192c96255d7a95feab2973f259a05be3d76d726f2df40e2fa0286d9210ebfa6 | Silhueta de skyline remota opcional; fallback local |

A licença das páginas de origem deve ser conferida novamente antes de distribuir o
jogo comercialmente. O pacote não redistribui esses binários.

## Bibliotecas pesquisadas, não importadas neste build

- ambientCG — https://ambientcg.com/ — materiais PBR CC0; nenhum binário novo foi
  baixado ou incorporado na V11.2.
- Quaternius — https://quaternius.com/ — verificar a licença específica do pacote
  (CC0 ou QAL); nenhum pacote foi incorporado nesta versão.
- Kenney — https://kenney.nl/assets — CC0; nenhuma peça foi incorporada nesta versão.

## Créditos e modificações

- Os materiais procedurais e a geometria de construção local são parte do código do
  projeto ДВОР.
- A textura Poly Haven é configurada com repetição UV, anisotropia limitada e escala
  de normal reduzida para manter a aparência do concreto.
- Os modelos GLB remotos não foram modificados nem incluídos fisicamente no ZIP.

## Alterações na V11.4

Nenhum modelo 3D ou textura externo foi baixado ou adicionado nesta revisão. A alteração
foi exclusivamente geométrica: remoção de uma placa legada na janela de serviço da
Guarita e correção do estado/colisão da porta externa do Bloco 3.

## Carro coberto
Covered Car, autor MP, https://polyhaven.com/a/covered_car, CC0. Baixado por baixar_modelos.sh (não incluído no ZIP).


## Alterações na V11.8

- A Chave 47 e os três sedãs procedurais são geometria e materiais próprios do projeto ДВОР; não possuem asset de terceiros.
- O modelo opcional `covered_car` permanece como referência Poly Haven CC0 e, quando presente, substitui apenas um veículo. O ZIP desta versão não contém os arquivos baixados.
- O manual F1, o evento único de Anya e a instrumentação de diagnóstico são implementações próprias do projeto.
- Nenhum modelo Lada 2105, Lada 2107, Moskvich 2140 ou Moskvich 2141 foi importado nesta versão.


## Alterações na V11.8

- Corrigida a chamada `profile.close()` para `profile.closePath()` na geometria extrudada da carroceria dos sedãs. `THREE.Shape` implementa `closePath()`; a chamada anterior inexistente interrompia a montagem da cena durante a criação dos veículos.
- Nenhum asset externo novo foi baixado ou incorporado nesta correção.
