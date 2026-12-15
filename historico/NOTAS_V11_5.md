# ДВОР V11.5 (o arquivo do jogo mantém o nome V11_4 para o inicializador)
Corrigido: softlock no autosave de fim de ronda (inclui saves já gravados); save do telefone final; áudio mudo ao carregar;
eventos ambientais não reiniciavam em Novo Jogo; slot corrompido invalidava todos; ESC/perda de foco não pausava.
Testado em Node: autosave de fim de ronda (1 e 5), recuperação desses saves, slot corrompido; node --check.
Não testado: navegador/WebGL, áudio, pausa, reinício de eventos.
V11.5.1: criado o material groundGlass (travava a inicialização); inicializador usa a porta fixa 8017.
V11.6: faixa e junta de concreto não cruzam mais as portas; marquise e lâmpada fora da janela; árvores ramificadas; carro CC0 opcional; janelas instanciadas sem descarte indevido.
