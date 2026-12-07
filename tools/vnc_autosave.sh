#!/usr/bin/env bash
export DISPLAY=:1 PATH="$HOME/.local/bin:$PATH"
T=0
while true; do
  if ! command -v websockify >/dev/null || \
     ! command -v xdotool >/dev/null || \
     ! command -v polishedmap >/dev/null; then
    bash tools/start_gui.sh >/tmp/gui.log 2>&1
  fi
  pgrep -x Xvfb >/dev/null || Xvfb :1 -screen 0 1920x1080x24 &
  DISPLAY=:1 xsetroot -cursor_name left_ptr 2>/dev/null
  ss -tln | grep -q :5901 || \
    x11vnc -display :1 -forever -nopw -rfbport 5901 &
  ss -tln | grep -q :6080 || \
    websockify --web=/usr/share/novnc 6080 localhost:5901 &
  pgrep -x polishedmap >/dev/null || \
    polishedmap /workspaces/PokeMagenta/Makefile &
  T=$((T+30))
  if [ "$T" -ge 120 ]; then
    T=0
    W=$(xdotool search --name "Polished Map" 2>/dev/null | head -n1)
    if [ -n "$W" ]; then
      case "$(xdotool getwindowname "$W" 2>/dev/null)" in
        *\**) xdotool windowactivate --sync "$W" \
              key --clearmodifiers ctrl+s ;;
      esac
    fi
  fi
  sleep 30
done
