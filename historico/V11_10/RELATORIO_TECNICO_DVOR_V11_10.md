# Relatório técnico — ДВОР V11.10

A V11.10 corrige as falhas de composição mostradas nas capturas da V11.8. As mudanças foram aplicadas sobre o HTML existente, preservando narrativa, rondas, inventário, saves, controles, HUD e sistemas de áudio.

## Resultado

1. A porta externa do Bloco 3 foi movida para a face externa da fachada. O letreiro voltou a ficar no plano externo e recebeu placa de suporte.
2. A porta interna do corredor foi aproximada da parede de fundo, removendo a fresta entre folha e alvenaria. A folha foi aumentada para 2,46 m e a verga foi alinhada ao seu topo.
3. Foi removido o segundo piso sobreposto no vestíbulo. O piso único tem 6 cm de espessura, fica 6 cm acima do terreno e mantém a soleira contínua; o piso duplicado foi removido para evitar z-fighting.
4. A porta do apartamento 47 foi reconstruída sem a marquise volumosa ou a placa “КВАРТИРА 47” em tamanho exagerado. A porta conserva o pivô usado pelo desbloqueio da chave 47.
5. O quadro com rostos geométricos foi trocado por uma foto analógica ficcional emoldurada. O desenho infantil foi redesenhado e também recebeu moldura.
6. O letreiro de arquivo foi reduzido e fixado à frente do armário.
7. Bancos e gangorra agora usam GLB CC0 da Tevy quando os arquivos locais ou a conexão de internet estão disponíveis. O script de download instalado no pacote verifica SHA-256. Os modelos procedurais permanecem apenas como fallback para evitar objetos ausentes em modo offline.

## Testes

As medidas finais foram afinadas nesta compilação: a verga da porta do apartamento 47 começa a 2,355 m (topo da folha); a porta externa do Bloco 3 tem 1 cm de folga sob a verga; o piso do vestíbulo tem topo a 0,06 m.


JavaScript passou na verificação sintática do Node.js. Os scripts shell passaram na validação `bash -n`. O teste automatizado via Chromium foi tentado, mas o navegador retornou `ERR_BLOCKED_BY_ADMINISTRATOR` ao abrir a URL local. Portanto, não declaro aprovados os testes visuais, de colisão em tempo real ou animação WebGL.

## Instalação dos modelos

Na pasta extraída:

```bash
chmod +x baixar_modelos_3d.sh INICIAR_DVOR_V11_10.sh
./baixar_modelos_3d.sh
./INICIAR_DVOR_V11_10.sh
```

Para iniciar sem baixar os modelos, rode apenas `./INICIAR_DVOR_V11_10.sh`; o jogo tenta os recursos remotos e mantém os fallbacks se falharem.

## Correção adicional de inicialização

Foi corrigido o `ReferenceError: frameEdge is not defined`: as duas molduras do vestíbulo referenciavam um material declarado apenas dentro de `addApartment47Door()`. Agora usam `decorFrameEdge`, material declarado no escopo compartilhado da cena. As referências locais `frameEdge` da porta do apartamento 47 permanecem locais. O marcador interno `window.__DVOR_BUILD__` também foi atualizado para `11.10`.
