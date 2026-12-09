#!/usr/bin/env bash
export DISPLAY=:1 PATH="$HOME/.local/bin:$PATH"
T=0
while sleep 30; do
  if ! pgrep -x Xvfb >/dev/null; then
    Xvfb :1 -screen 0 1920x1080x24 >/dev/null 2>&1 &
    sleep 1
    xsetroot -cursor_name left_ptr 2>/dev/null
    fluxbox >/dev/null 2>&1 &
  fi
  pgrep -x x11vnc >/dev/null || \
    x11vnc -display :1 -forever -nopw -rfbport 5901 >/dev/null 2>&1 &
  pgrep -f "websockify.*6080" >/dev/null || \
    websockify --web=/usr/share/novnc 6080 localhost:5901 >/dev/null 2>&1 &
  pgrep -x polishedmap >/dev/null || \
    polishedmap /workspaces/PokeMagenta/Makefile >/dev/null 2>&1 &
  T=$((T+30))
  [ "$T" -lt 120 ] && continue
  T=0
  W=$(xdotool search --name "Polished Map" 2>/dev/null | head -n1)
  [ -z "$W" ] && continue
  case "$(xdotool getwindowname "$W" 2>/dev/null)" in
    *\**) xdotool windowactivate --sync "$W" key --clearmodifiers ctrl+s ;;
  esac
done





