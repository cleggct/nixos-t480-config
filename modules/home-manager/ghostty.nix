{ config, ... }:
# Ghostty terminal, carrying over the previous kitty settings.
{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Gruvbox Dark";
      font-family = "BlexMono Nerd Font";
      font-size = 14;
      background-opacity = 0.8;
      background-blur = true;
      window-decoration = false;
      window-padding-x = 10;
      window-padding-y = 10;
      confirm-close-surface = false;
      # Start fish (bash remains the login shell)
      command = "${config.programs.fish.package}/bin/fish";
    };
  };
}
