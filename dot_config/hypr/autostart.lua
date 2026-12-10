hl.on("hyprland.start", function()
  hl.exec_cmd("steam -silent")
  hl.exec_cmd(
    'if [ "$(hostname)" = tranchion ]; then exec bash "$HOME/.config/hypr/scripts/watch-display-refresh.sh"; fi')
end)
