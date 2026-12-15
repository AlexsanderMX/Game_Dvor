# Relatório técnico — ДВОР V11.12

## Base
Atualização incremental sobre o projeto V11.11 fornecido, preservando a estrutura, as rondas e o esquema de salvamento.

## Alterações
1. **Voz:** retirada a síntese de fala do player da fita. A fita reproduz ruído analógico curto; o diálogo permanece somente como texto.
2. **Apartamento 47:** removido o evento tonal posicional acionado próximo à janela.
3. **Jumpscare:** eliminados giro instantâneo, pulso de escala, som grave, interferência e tremor de câmera extra. A personagem mantém rotação gradual e registro em diário sem susto abrupto.
4. **Fotografia:** incluído asset local ficcional de Elena e Anya em `assets/elena_anya_1980.png`, aplicado à moldura do vestíbulo e ao quadro familiar do apartamento.
5. **Parede do quadro:** moldura deslocada para encostar na face interna da parede lateral; distância nominal do centro da moldura ao plano de referência: 0,02 m.
6. **Corredor:** fechamento integral do vão no fim do vestíbulo da entrada 3; collider correspondente adicionado.
7. **Sinalização:** função comum `enamelPlaqueTexture()` aplicada a placas de entrada, apartamento 14, apartamento 47, caixas técnicas, entrada 3 e portão.
8. **Narrativa:** data da fotografia corrigida para verão de 1980; nomenclatura de entrada 3 distinguida de Bloco 17; tarefas do arquivo e apartamento 47 alinhadas aos objetos físicos.

## Limitação — entrada do café
Não existe no HTML V11.11 nenhuma identificação por texto ou nome de objeto contendo café/cafe/кофе. O código tem uma entrada genérica no edifício norte e o vestíbulo da entrada 3, mas não há uma cena de café identificável. Foi removido o painel decorativo maciço imediatamente atrás de entradas genéricas; não foi cortada uma abertura aleatória no volume estrutural, pois isso poderia deixar uma passagem sem interior ou quebrar outro bloco. Uma captura mostrando essa porta permite localizar e corrigir a malha exata.

## Testes
Os testes estáticos serão reportados no pacote após execução de `node --check`, `bash -n`, verificação de IDs, conferência do asset e integridade ZIP. Não declarar renderização WebGL validada se o Chromium não concluir o carregamento.

## Resultado dos testes executados nesta compilação
- `node --check` no bloco JavaScript inline: aprovado.
- `bash -n INICIAR_DVOR_V11_12.sh`: aprovado.
- `bash -n baixar_modelos_3d.sh`: aprovado.
- Parse HTML: 105 IDs, nenhum duplicado.
- Recurso `assets/elena_anya_1980.png`: presente (2.715.046 bytes).
- Servidor HTTP local: HTML e fotografia responderam HTTP 200.
- Chromium headless: não foi possível iniciar EGL/ANGLE/WebGL (`EGL_NOT_INITIALIZED`); renderização 3D não validada.
