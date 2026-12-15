# Relatório técnico — ДВОР V11.8

## Problema reportado

A captura do usuário mostrou a tela de inicialização interrompida com a mensagem:

`profile.close is not a function`

A chamada estava na função `car()`, ao fechar o contorno usado por `THREE.ExtrudeGeometry` para gerar a carroceria dos veículos procedurais. A variável `profile` é uma instância de `THREE.Shape`. A API do Three.js fecha esse caminho com `closePath()`, não com `close()`.

## Correção aplicada

- Substituída exclusivamente a chamada `profile.close()` por `profile.closePath()` na geometria dos sedãs.
- Mantidos os demais pontos do projeto V11.7: chave, modelos procedurais, manual F1, evento de Anya, menus, salvamentos, assets opcionais e configurações.
- Build, título, inicializador e documentação atualizados para V11.8.

## Verificações

- A busca no HTML atualizado não encontra mais `profile.close()`; encontra `profile.closePath()`.
- Os outros contornos `THREE.Shape` examinados usam `closePath()`.
- `node --check` no JavaScript embutido: aprovado.
- `bash -n` no inicializador V11.8: aprovado.
- Parse estrutural do HTML com BeautifulSoup: aprovado; 105 IDs, sem duplicatas.
- Verificação estática da correção: aprovada; `profile.close()` ausente e `profile.closePath()` presente.
- Servidor HTTP local: o arquivo HTML respondeu; o servidor de teste local entregou a build.
- Chromium/Playwright: tentativa de abrir `http://127.0.0.1:8018/` bloqueada pelo ambiente com `ERR_BLOCKED_BY_ADMINISTRATOR`. Portanto, não foi possível validar a cena renderizada após a correção.

## Limitações

Esta atualização corrige a causa exata da falha apresentada. Ela não substitui a validação de todos os sistemas gráficos/sonoros e não incorpora novos modelos GLB. O projeto permanece dependente dos recursos externos opcionais já descritos no manifesto de créditos.
