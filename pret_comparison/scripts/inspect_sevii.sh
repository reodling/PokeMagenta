#!/usr/bin/env bash
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
cd "$ROOT_DIR"

OUT="pret_comparison/sevii_audit.txt"
mkdir -p pret_comparison

{
  echo "=== 1. NEW/CUSTOM MAPS (constants/map_constants.asm) ==="
  git diff pokeyellow/master HEAD -- constants/map_constants.asm | grep '^+' || true

  echo -e "\n=== 2. TILESETS (constants/tileset_constants.asm & gfx/tilesets) ==="
  git diff pokeyellow/master HEAD -- constants/tileset_constants.asm | grep '^+' || true
  git diff --name-status pokeyellow/master HEAD -- gfx/tilesets/ data/tilesets/

  echo -e "\n=== 3. LOCATIONS / TOWN MAP (data/maps/town_map*) ==="
  git diff --name-status pokeyellow/master HEAD -- data/maps/town_map*

  echo -e "\n=== 4. EVENTS & FLAGS (constants/event_constants.asm) ==="
  git diff pokeyellow/master HEAD -- constants/event_constants.asm | grep '^+' | head -n 60 || true

  echo -e "\n=== 5. AUDIO / MUSIC (constants/music_constants.asm & audio/) ==="
  git diff pokeyellow/master HEAD -- constants/music_constants.asm | grep '^+' || true
  git diff --name-status pokeyellow/master HEAD -- audio/

  echo -e "\n=== 6. TRAINERS (constants/trainer_constants.asm & data/trainers/) ==="
  git diff pokeyellow/master HEAD -- constants/trainer_constants.asm | grep '^+' || true
  git diff --name-status pokeyellow/master HEAD -- data/trainers/
} > "$OUT"

cat "$OUT"
