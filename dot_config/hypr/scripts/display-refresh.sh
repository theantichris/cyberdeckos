#!/usr/bin/env bash

profile=$(powerprofilesctl get) || exit 1

case "$profile" in
  power-saver)
    refresh=75
    brightness_action=dim
    ;;
  balanced|performance)
    refresh=240
    brightness_action=restore
    ;;
  *)
    printf 'Unexpected power profile: %s\n' "$profile" >&2
    exit 1
    ;;
esac

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1

hyprctl eval "hl.monitor({output = 'eDP-1', mode = '3840x2400@${refresh}', position = '0x0', scale = 2, bitdepth = 10, cm = 'hdr'})" || exit 1

bash "$script_dir/display-brightness.sh" "$brightness_action" || exit 1

if [[ "${1:-}" == "--notify" ]]; then
  notify-send "Power profile" "$profile // ${refresh} Hz"
fi
