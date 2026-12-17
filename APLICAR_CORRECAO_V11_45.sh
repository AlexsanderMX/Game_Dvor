#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PAYLOAD="$SCRIPT_DIR/PATCH_PAYLOAD"
HTML="DVOR_Patio_V11_37_PTBR.html"
ROOT="$(dirname "$SCRIPT_DIR")"
if [[ ! -f "$PAYLOAD/$HTML" ]]; then
  echo "ERRO: HTML do patch não encontrado em $PAYLOAD"
  exit 1
fi
if [[ ! -f "$ROOT/$HTML" || ! -d "$ROOT/assets/audio" ]]; then
  echo "ERRO: coloque a pasta DVOR_V11_45_PATCH dentro da raiz da instalação V11.44."
  echo "A raiz deve conter $HTML e assets/audio/. Nenhum arquivo foi alterado."
  exit 2
fi
# Require the audio assets to be present, but never copy or modify them.
expected=(
  music/music_menu.ogg music/music_exploration.ogg music/music_investigation.ogg music/music_tension.ogg music/music_ending.ogg
  ambience/ambience_exterior.ogg ambience/ambience_corridor.ogg ambience/ambience_guard_booth.ogg ambience/ambience_playground.ogg ambience/ambience_boiler_room.ogg ambience/ambience_electrical_room.ogg ambience/ambience_archive.ogg ambience/ambience_apartment_47.ogg
  sfx/footstep_snow.ogg sfx/footstep_concrete.ogg sfx/footstep_wood.ogg sfx/footstep_metal.ogg sfx/swing_creak.ogg sfx/pipe_knock.ogg sfx/radio_static.ogg sfx/tape_hiss.ogg sfx/door_creak.ogg sfx/telephone_ring.ogg sfx/crt_power_tick.ogg sfx/three_pulse_signal.ogg sfx/typewriter_tick.ogg
)
missing=()
for rel in "${expected[@]}"; do [[ -s "$ROOT/assets/audio/$rel" ]] || missing+=("$rel"); done
if ((${#missing[@]})); then
  printf 'ERRO: áudio incompleto (%d/26). Não apliquei a atualização. Ausentes:\n' "$((26-${#missing[@]}))"
  printf ' - %s\n' "${missing[@]}"
  echo "Restaure primeiro os arquivos de áudio da V11.44; este patch não os contém nem os altera."
  exit 3
fi
STAMP="$(date +%Y%m%d_%H%M%S)"
mkdir -p "$ROOT/backups"
cp -p "$ROOT/$HTML" "$ROOT/backups/${HTML%.html}.pre_V11_45_${STAMP}.html"
install -m 0644 "$PAYLOAD/$HTML" "$ROOT/$HTML"
echo "V11.45 aplicada."
echo "Placas repetidas das entradas e plaquetas externas dos armários removidas."
echo "Áudio validado: 26/26 arquivos encontrados; nenhum arquivo de áudio foi copiado ou alterado."
echo "Backup do HTML anterior: backups/${HTML%.html}.pre_V11_45_${STAMP}.html"
