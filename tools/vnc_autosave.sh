#!/usr/bin/env bash
export DISPLAY=:1
while sleep 120; do
  W=$(xdotool search --name "Polished Map" 2>/dev/null | head -n1)
  [ -n "$W" ] || continue
  case "$(xdotool getwindowname "$W" 2>/dev/null)" in
    *\**) xdotool windowactivate --sync "$W" key --clearmodifiers ctrl+s ;;
  esac
done
