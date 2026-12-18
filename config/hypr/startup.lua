-- See https://wiki.hypr.land/Configuring/Basics/Autostart/ for details.

-- Autostart applications.
hl.on("hyprland.start", function()
  hl.exec_cmd("pidof hyprlock || hyprlock")
  hl.exec_cmd("elephant")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("walker --gapplication-service")
  hl.exec_cmd("systemctl --user start swayosd.service")
  hl.exec_cmd("waybar")
  hl.exec_cmd("systemctl --user start voxtype.service")

  -- Load the key at login. The socket path is explicit because the compositor
  -- may start before environment.d reaches it.
  hl.exec_cmd("SSH_AUTH_SOCK=\"$XDG_RUNTIME_DIR/ssh-agent.socket\" ssh-add \"$HOME/.ssh/id_ecdsa\"")
end)
