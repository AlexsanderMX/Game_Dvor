#!/usr/bin/env bash
set -Eeuo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
GAME="DVOR_Patio_V11_10_PTBR.html"
if ! command -v python3 >/dev/null 2>&1; then
  echo "ERRO: Python 3 não encontrado. Instale com: sudo pacman -S python"
  exit 1
fi
if [[ ! -f "$GAME" ]]; then
  echo "ERRO: $GAME não foi encontrado na pasta atual."
  exit 1
fi
python3 - <<'PY'
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from functools import partial
import threading, webbrowser

GAME = "DVOR_Patio_V11_10_PTBR.html"
handler = partial(SimpleHTTPRequestHandler, directory='.')
try:
    server = ThreadingHTTPServer(('127.0.0.1', 8018), handler)
except OSError:
    raise SystemExit('ERRO: a porta 8017 está ocupada. Feche a versão anterior com CTRL+C e tente novamente.')
server.daemon_threads = True
url = f'http://127.0.0.1:{server.server_address[1]}/{GAME}'
print('=' * 68)
print('ДВОР — PÁTIO · V11.10')
print('Jogo:', url)
print('Servidor local ativo. Para encerrar, pressione CTRL+C.')
print('Modelos externos: rode baixar_modelos_3d.sh para instalar os GLB localmente.')
print('Sem os GLB, o jogo mantém os modelos de fallback.')
print('=' * 68, flush=True)
threading.Timer(0.8, lambda: webbrowser.open_new_tab(url)).start()
try:
    server.serve_forever(poll_interval=0.25)
except KeyboardInterrupt:
    print('\nServidor ДВОР encerrado.')
finally:
    server.server_close()
PY
