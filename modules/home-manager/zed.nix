{ pkgs, ... }:
# Zed editor. Settings below are defaults; changes made inside Zed are kept
# (mutableUserSettings is on by default).
{
  programs.zed-editor = {
    enable = true;

    # Extensions Zed installs on first launch
    extensions = [ "nix" ];

    # Language servers from nixpkgs (Zed's own downloads don't run on NixOS)
    extraPackages = with pkgs; [ nixd nixfmt ];

    userSettings = {
      theme = {
        mode = "dark";
        dark = "Gruvbox Dark";
        light = "Gruvbox Light";
      };
      buffer_font_family = "BlexMono Nerd Font";
      buffer_font_size = 15;
      ui_font_family = "IBM Plex Sans";
      ui_font_size = 16;
      terminal.shell.program = "fish";
      languages.Nix = {
        language_servers = [ "nixd" "!nil" ];
        formatter.external.command = "nixfmt";
      };
    };
  };
}
