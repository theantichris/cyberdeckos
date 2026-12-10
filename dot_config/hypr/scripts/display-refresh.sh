#!/usr/bin/env bash

profile=$(powerprofilesctl get) || exit 1

case "$profile" in
  power-saver)
    refresh=75
    ;;
  balanced|performance)
    refresh=240
    ;;
  *)
    printf 'Unexpected power profile: %s\n' "$profile" >&2
    exit 1
    ;;
esac

hyprctl eval "hl.monitor({output = 'eDP-1', mode = '3840x2400@${refresh}', position = '0x0', scale = 2, bitdepth = 10, cm = 'hdr'})"
