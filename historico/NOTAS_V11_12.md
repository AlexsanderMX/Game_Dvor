# ДВОР — Pátio V11.12

## Áudio e susto
- Removida a síntese de voz do áudio da fita de Elena. A ação reproduz somente um trecho curto de hiss analógico; as falas continuam como texto narrativo.
- Removido o sussurro tonal acionado junto à janela do apartamento 47.
- A aparição de Anya não executa mais snap de rotação, pulso de escala, impacto grave, interferência ou tremor adicional da câmera.
- O evento é registrado silenciosamente; a menina mantém a rotação lenta já interpolada pelo sistema de animação.

## Fotografia e quadros
- Substituída a imagem procedural de silhuetas por uma fotografia ficcional de Elena e Anya, criada especificamente para o projeto.
- A imagem está incluída localmente em `assets/elena_anya_1980.png`; não depende de servidor de terceiros.
- A fotografia aparece no vestíbulo da entrada 3 e no quadro familiar do apartamento 47.
- A moldura do vestíbulo foi ampliada para formato paisagem e aproximada da superfície real da parede lateral.

## Arquitetura
- O corredor da entrada 3 agora termina numa parede interna contínua, sem um vão de 4,35 × 2,62 m que levava ao vazio.
- A colisão foi atualizada para cobrir a parede de fechamento.
- O painel maciço colocado imediatamente atrás da folha de entradas genéricas foi removido; montantes e verga permanecem.
- As placas de entrada, número 14, número 47, caixas técnicas e portão usam o mesmo padrão de placa esmaltada.

## Coerência narrativa
- A transição da ronda 2 agora confirma a anotação “verão de 1980”, em vez de dizer que a fotografia não tem data.
- O texto deixa de chamar a entrada 3 de “Bloco 3”. Bloco 17 é o conjunto residencial; as entradas são numeradas individualmente.
- Marcador de arquivo alinhado à posição real do armário.
- Tarefa do apartamento 47 alinhada à porta física e identificada como entrada 4.
- A mensagem de porta trancada usa a mesma nomenclatura da tarefa.

## Limite conhecido
O código de origem não possui uma cena, objeto ou malha que identifique explicitamente um café. O painel genérico de porta foi removido, mas não foi feita uma reconstrução completa de um interior de café, nem foi possível confirmar qual entrada visual o usuário chama de “porta do café”. Isso precisa de uma captura da porta específica para evitar abrir a parede errada.
