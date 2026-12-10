#!/usr/bin/env bash

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1

bash "$script_dir/display-refresh.sh" || exit 1

gdbus monitor --system --dest org.freedesktop.UPower.PowerProfiles --object-path /org/freedesktop/UPower/PowerProfiles |
  while IFS= read -r line; do
    case "$line" in *PropertiesChanged*ActiveProfile*)
        bash "$script_dir/display-refresh.sh" --notify
        ;;
    esac
  done
