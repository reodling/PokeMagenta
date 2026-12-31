#!/usr/bin/env bash
TMPDIR="${TMPDIR:-/tmp}"
[ -z "$FLOCKED" ] && exec env FLOCKED=1 flock -n "$TMPDIR/start_gui.lock" "$0" "$@"
set -e
export PATH="$HOME/.local/bin:$HOME/.local/share/gb-asm-tools/tools:$PATH"
mkdir -p "$HOME/.local/bin" "$HOME/.local/share" "$HOME/.fluxbox"

if ! command -v websockify >/dev/null || ! command -v cmake >/dev/null; then
  sudo apt-get update && sudo apt-get install -y xdotool x11-xserver-utils \
    xvfb fluxbox x11vnc novnc websockify cmake libx11-dev \
    libxft-dev libxext-dev libxfixes-dev libxcursor-dev \
    libxrender-dev libxinerama-dev libfontconfig1-dev \
    libxpm-dev libpng-dev zlib1g-dev mtpaint mgba-qt xterm
fi

if [ ! -x "$HOME/.local/bin/fltk-config" ]; then
  R_FL=$(printf 'https://%s/%s/%s' github.com fltk fltk.git)
  rm -rf "$TMPDIR/fltk"
  git clone --depth 1 --branch release-1.4.4 "$R_FL" "$TMPDIR/fltk"
  cmake -DFLTK_BUILD_GL=OFF -S "$TMPDIR/fltk" -B "$TMPDIR/fltk/build" \
    -DCMAKE_INSTALL_PREFIX="$HOME/.local" \
    -DFLTK_BUILD_TEST=OFF -DFLTK_BUILD_EXAMPLES=OFF
  cmake --build "$TMPDIR/fltk/build" -j"$(nproc)"
  cmake --install "$TMPDIR/fltk/build"
fi

build_fltk() {
  local bin="$1" repo="$2"
  if [ ! -x "$HOME/.local/bin/$bin" ]; then
    rm -rf "$TMPDIR/$bin" && git clone --depth 1 "$repo" "$TMPDIR/$bin"
    [ "$bin" = "polishedmap" ] && python3 tools/patch_polishedmap.py
    make -C "$TMPDIR/$bin" -j"$(nproc)" \
      fltk-config="$HOME/.local/bin/fltk-config"
    cp "$TMPDIR/$bin/bin/$bin" "$HOME/.local/bin/$bin"
  fi
}

R_PM=$(printf 'https://%s/%s/%s' github.com Rangi42 polished-map.git)
R_TS=$(printf 'https://%s/%s/%s' github.com Rangi42 tilemap-studio.git)
R_MD=$(printf 'https://%s/%s/%s' github.com mtolly pokemid.git)
R_GB=$(printf 'https://%s/%s/%s' github.com pret gb-asm-tools.git)
R_MG=$(printf 'https://%s/%s/%s' github.com mattcurrie mgbdis.git)

build_fltk polishedmap "$R_PM"
build_fltk tilemapstudio "$R_TS"

if [ ! -x "$HOME/.local/bin/pokemid" ]; then
  command -v cabal >/dev/null || \
    (sudo apt-get update && sudo apt-get install -y ghc cabal-install)
  mkdir -p "$HOME/.cabal"
  H_URL=$(printf 'http://%s/' hackage.haskell.org)
  printf 'repository hackage.haskell.org\n  url: %s\n  secure: False\n' \
    "$H_URL" > "$HOME/.cabal/config"
  rm -rf "$TMPDIR/pokemid" && git clone --depth 1 "$R_MD" "$TMPDIR/pokemid"
  (cd "$TMPDIR/pokemid" && cabal update && \
    cabal install --installdir="$HOME/.local/bin" \
    --overwrite-policy=always)
fi

[ -d "$HOME/.local/share/gb-asm-tools" ] || \
  git clone --depth 1 "$R_GB" "$HOME/.local/share/gb-asm-tools"
if [ ! -x "$HOME/.local/bin/mgbdis" ]; then
  git clone --depth 1 "$R_MG" "$HOME/.local/share/mgbdis"
  ln -sf "$HOME/.local/share/mgbdis/mgbdis.py" "$HOME/.local/bin/mgbdis"
  chmod +x "$HOME/.local/share/mgbdis/mgbdis.py"
fi

cat << 'MENU' > "$HOME/.fluxbox/menu"
[begin] (PokeColours)
  [exec] (Polished Map) {polishedmap /workspaces/PokeColours/Makefile}
  [exec] (Tilemap Studio) {tilemapstudio}
  [exec] (mtPaint Pixel Editor) {mtpaint}
  [exec] (mGBA) {mgba-qt /workspaces/PokeColours/pokecolours_debug.gbc}
  [exec] (Terminal) {xterm}
[end]
MENU

if ! pgrep -x Xvfb >/dev/null; then
  Xvfb :1 -screen 0 1920x1080x24 >/dev/null 2>&1 &
command -v xsetroot >/dev/null && DISPLAY=:1 xsetroot -cursor_name left_ptr
  sleep 1
  DISPLAY=:1 fluxbox >/dev/null 2>&1 &
  x11vnc -display :1 -forever -nopw -rfbport 5901 >/dev/null 2>&1 &
  websockify --web=/usr/share/novnc 6080 localhost:5901 >/dev/null 2>&1 &
else
  DISPLAY=:1 fluxbox-remote restart 2>/dev/null || true
fi

pkill -x polishedmap || true
DISPLAY=:1 polishedmap /workspaces/PokeColours/Makefile >/dev/null 2>&1 &
nohup bash tools/vnc_autosave.sh >"$TMPDIR/autosave.log" 2>&1 &
