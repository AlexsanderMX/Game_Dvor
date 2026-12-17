#!/usr/bin/env bash
set -Eeuo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
GAME="DVOR_Patio_V11_36_PTBR.html"
if ! command -v python3 >/dev/null 2>&1; then
  echo "ERRO: Python 3 não encontrado. Instale com: sudo pacman -S python"
  exit 1
fi
if [[ ! -f "$GAME" ]]; then
  echo "ERRO: $GAME não foi encontrado na pasta atual."
  exit 1
fi
for asset in assets/elena_anya_1980.png assets/elena_anya_home_1981.jpg; do
  if [[ ! -f "$asset" ]]; then
    echo "ERRO: recurso obrigatório $asset não foi encontrado. Reextraia o ZIP completo."
    exit 1
  fi
done
python3 - <<'PYTHON'
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from functools import partial
import threading, webbrowser
GAME = "DVOR_Patio_V11_36_PTBR.html"
PORT = 8036
handler = partial(SimpleHTTPRequestHandler, directory='.')
try:
    server = ThreadingHTTPServer(('127.0.0.1', PORT), handler)
except OSError:
    raise SystemExit(f'ERRO: a porta {PORT} está ocupada. Feche a outra versão do ДВОР com CTRL+C.')
server.daemon_threads = True
url = f'http://127.0.0.1:{server.server_address[1]}/{GAME}'
print('=' * 72)
print('ДВОР — PÁTIO · V11.36 · ULTRA AUDIO DESIGN')
print('Jogo:', url)
print('Servidor local ativo. Para encerrar, pressione CTRL+C.')
print('Áudio local: assets/audio/ · músicas, ambiências e efeitos originais sem fala.')
print('As fotografias de Elena e Anya estão incorporadas no HTML; os originais ficam em assets/.')
print('Modelos adicionais opcionais: ./baixar_modelos_3d.sh')
print('Terminal CRT: E na guarita ou F6 dentro dela. Mapa: K. Diagnóstico: CTRL+F3.')
print('=' * 72, flush=True)
threading.Timer(0.8, lambda: webbrowser.open_new_tab(url)).start()
try:
    server.serve_forever(poll_interval=0.25)
except KeyboardInterrupt:
    print('\nServidor ДВОР encerrado.')
finally:
    server.server_close()
PYTHON
