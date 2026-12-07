#!/usr/bin/env bash
if ! pgrep -x Xvfb >/dev/null; then
  Xvfb :1 -screen 0 1280x800x24 >/dev/null 2>&1 &
  sleep 1
  DISPLAY=:1 fluxbox >/dev/null 2>&1 &
  x11vnc -display :1 -forever -nopw -rfbport 5901 >/dev/null 2>&1 &
  websockify --web=/usr/share/novnc 6080 localhost:5901 >/dev/null 2>&1 &
fi
if ! pgrep -x polishedmap >/dev/null && [ -x "$HOME/.local/bin/polishedmap" ]; then
  DISPLAY=:1 "$HOME/.local/bin/polishedmap" /workspaces/PokeMagenta >/dev/null 2>&1 &
fi
