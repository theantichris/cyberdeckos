#!/usr/bin/env bash

state_file="${XDG_RUNTIME_DIR:?XDG_RUNTIME_DIR is not set}/hypr-display-brightness"

case "${1:-}" in
  dim)
    brightness=$(brightnessctl --device=intel_backlight get) || exit 1
    maximum=$(brightnessctl --device=intel_backlight max) || exit 1
    limit=$((maximum * 40 / 100))

    if (( brightness > limit )); then
      if [[ ! -e "$state_file" ]]; then
        printf '%s\n' "$brightness" > "$state_file" || exit 1
      fi
      brightnessctl --device=intel_backlight set "$limit" || exit 1
    fi
    ;;
  restore)
    if [[ -f "$state_file" ]]; then
      IFS= read -r brightness < "$state_file" || exit 1
      brightnessctl --device=intel_backlight set "$brightness" || exit 1
      rm -- "$state_file"
    fi
    ;;
  *)
    printf 'Usage: %s {dim|restore}\n' "$0" >&2
    exit 2
    ;;
esac


