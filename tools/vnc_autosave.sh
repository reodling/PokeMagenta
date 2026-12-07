#!/usr/bin/env bash
export DISPLAY=:1
export PATH="$HOME/.local/bin:$PATH"
T=0
while sleep 30; do
  pgrep -x Xvfb >/dev/null || Xvfb :1 -screen 0 1920x1080x24 &
  ss -tln | grep -q :5901 || x11vnc -display :1 -forever -nopw -rfbport 5901 &
  ss -tln | grep -q :6080 || websockify --web=/usr/share/novnc 6080 localhost:5901 &
  pgrep -x polishedmap >/dev/null || polishedmap /workspaces/PokeMagenta/Makefile &
  T=$((T + 30)); [ "$T" -lt 120 ] && continue; T=0
  W=$(xdotool search --name "Polished Map" 2>/dev/null | head -n1)
  [ -n "$W" ] || continue
  case "$(xdotool getwindowname "$W" 2>/dev/null)" in
    *\**) xdotool windowactivate --sync "$W" key --clearmodifiers ctrl+s ;;
  esac
done
