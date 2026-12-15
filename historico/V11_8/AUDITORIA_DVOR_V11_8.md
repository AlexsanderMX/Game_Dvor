# ДВОР — Pátio · Auditoria V11.8

## Origem

- Base imediata: pacote V11.7 gerado nesta conversa a partir do ZIP V11.6 do usuário.
- Entrada: `DVOR_Patio_V11_8_PTBR.html`.
- Objetivo desta revisão: corrigir a falha reportada por captura de tela durante a inicialização da cena.

## Causa raiz

O HTML continha, na função `car()`, a sequência `const profile=new THREE.Shape()` seguida por `profile.close()`. O método `close()` não existe no objeto `THREE.Shape`, então o runtime lançava `TypeError: profile.close is not a function` enquanto criava a malha extrudada da carroceria. Como a exceção acontecia durante a montagem da cena, o jogo abortava o carregamento e apresentava o painel vermelho.

## Correção

A chamada foi trocada por `profile.closePath()`, método correto para fechar o caminho de uma forma no Three.js r128 usado pelo projeto. Os demais elementos do jogo foram preservados.

## Escopo não alterado

Nenhuma alteração foi feita nesta revisão na narrativa, progressão das cinco rondas, inventário, salvamentos, controles, interface, colisões, áudio, assets remotos ou evento de Anya, além da atualização de identificação da build para V11.8.

## Verificações finais

- JavaScript embutido: `node --check` aprovado.
- Inicializador: `bash -n` aprovado.
- HTML: parse estrutural aprovado, com 105 IDs sem duplicatas.
- Checagem de regressão específica: não resta `profile.close()`; a carroceria usa `profile.closePath()`.
- Identificação: título e `window.__DVOR_BUILD__` indicam V11.8; o inicializador referencia o HTML V11.8.
- O servidor HTTP local respondeu ao arquivo da build.

## Limitação de teste visual

A tentativa de automação com Chromium/Playwright foi bloqueada pelo próprio ambiente ao abrir `http://127.0.0.1:8018/`, retornando `ERR_BLOCKED_BY_ADMINISTRATOR`. Assim, a correção foi validada estaticamente, mas não foi possível confirmar a renderização WebGL nem capturar a cena no navegador nesta sessão.
