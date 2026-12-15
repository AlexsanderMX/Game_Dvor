#!/usr/bin/env bash
set -Eeuo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
python3 - <<'PY'
from pathlib import Path
from urllib.request import Request, urlopen
from hashlib import sha256
import os

assets = [
    {
        "name": "Banco de parque (Tevy, CC0)",
        "url": "https://tevy.dev/models/park-bench/v1/lod0.glb",
        "path": Path("modelos/props/park_bench.glb"),
        "sha256": "9525b92636291def968243fb78f9d13ae18597b4835006c6d0b7056591e49787",
    },
    {
        "name": "Gangorra de parquinho (Tevy, CC0)",
        "url": "https://tevy.dev/models/playground-seesaw/v1/lod0.glb",
        "path": Path("modelos/props/playground_seesaw.glb"),
        "sha256": "d71e555cd919c6738011f3423d8378c2de7a45c75dab05b1b0757d7e1c508035",
    },
]

for asset in assets:
    target = asset["path"]
    target.parent.mkdir(parents=True, exist_ok=True)
    if target.exists() and sha256(target.read_bytes()).hexdigest() == asset["sha256"]:
        print(f"[OK] {asset['name']} já está instalado.")
        continue
    temp = target.with_suffix(target.suffix + ".part")
    print(f"[DOWNLOAD] {asset['name']}...")
    request = Request(asset["url"], headers={"User-Agent": "DVOR-Patio/11.11 asset downloader"})
    try:
        with urlopen(request, timeout=90) as response, temp.open("wb") as output:
            while True:
                chunk = response.read(1024 * 1024)
                if not chunk:
                    break
                output.write(chunk)
        digest = sha256(temp.read_bytes()).hexdigest()
        if digest != asset["sha256"]:
            raise RuntimeError(f"SHA-256 não confere: {digest}")
        os.replace(temp, target)
        print(f"[OK] salvo em {target}")
    except Exception as error:
        temp.unlink(missing_ok=True)
        raise SystemExit(f"[ERRO] Não foi possível obter {asset['name']}: {error}\nVerifique a conexão e execute novamente.")

print("\nModelos instalados e verificados. Inicie o jogo com INICIAR_DVOR_V11_11.sh.")
PY
