#!/usr/bin/env bash
set -e
make
BGB=$(find /mnt/c -maxdepth 5 -iname "bgb.exe" 2>/dev/null | head -n 1)
if [ -z "$BGB" ]; then
  echo "bgb.exe not found under /mnt/c"
  exit 1
fi
ROM=$(wslpath -w "$PWD/pokemagenta.gbc")
"$BGB" "$ROM" >/dev/null 2>&1 &
