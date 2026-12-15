#!/usr/bin/env bash
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && exec python3 - <<'PY'
import hashlib,json,os,urllib.request
def get(u): return urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'DVOR-game/1.0'}),timeout=60).read()
info=json.loads(get('https://api.polyhaven.com/files/covered_car'))['gltf']['1k']['gltf']
for path,f in {'covered_car_1k.gltf':info,**info['include']}.items():
    data=get(f['url'])
    if hashlib.md5(data).hexdigest()!=f['md5']: raise SystemExit('ERRO: download corrompido: '+path)
    dest=os.path.join('modelos/covered_car',path); os.makedirs(os.path.dirname(dest),exist_ok=True)
    open(dest,'wb').write(data); print('OK',path)
print('Pronto. Reinicie o jogo.')
PY
