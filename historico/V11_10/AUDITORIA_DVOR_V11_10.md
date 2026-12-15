# Auditoria de cenário — V11.10

## Alterações executadas no código

| Item | Ação | Estado estático |
|---|---|---|
| Porta externa do Bloco 3 | Moldura/folha reposicionadas para o lado externo da fachada | Corrigido no código |
| Porta interna do vestíbulo | Folha movida para a face interna da parede, vão superior preenchido por verga contínua | Corrigido no código |
| Piso do vestíbulo | Removido piso duplicado sobreposto; piso único elevado 0,06 m no topo | Corrigido no código |
| Porta do apartamento 47 | Substituído conjunto genérico com marquise por moldura e folha construídas para a abertura existente | Corrigido no código |
| Fotografia no vestíbulo | Nova composição de foto analógica e moldura com vidro | Corrigido no código |
| Desenho infantil | Nova arte em papel envelhecido e moldura | Corrigido no código |
| Placa do arquivo | Reduzida a placa esmaltada “АРХИВ” no painel do armário | Corrigido no código |
| Banco do pátio/vestíbulo | Integração com GLB Tevy CC0 e fallback procedural | Implementado; precisa de download ou acesso externo no jogo |
| Gangorra | Integração com GLB Tevy CC0; anima peça nomeada `seesaw` | Implementado; precisa de download ou acesso externo no jogo |

## Verificações efetuadas

- `node --check` no script JavaScript inline: aprovado.
- `bash -n` no inicializador e no downloader: aprovado.
- O downloader contém os hashes SHA-256 esperados e valida os binários após o download. Os arquivos GLB não foram baixados neste ambiente; a instalação depende de executar `baixar_modelos_3d.sh` com acesso à internet.
- Integridade do ZIP: verificada com `unzip -t` após o empacotamento.

## Limitação de validação

O Chromium disponibilizado neste ambiente recusou a navegação para a URL local com `ERR_BLOCKED_BY_ADMINISTRATOR`; por isso não foi possível confirmar a renderização WebGL nem fotografar a V11.10 em execução. As correções de geometria foram aplicadas e analisadas no código, mas o resultado visual precisa de uma sessão no Chromium do usuário. Os GLB externos dependem do script `baixar_modelos_3d.sh` ou da conexão do navegador com `tevy.dev`.
