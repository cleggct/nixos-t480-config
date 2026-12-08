{ pkgs, ... }:
# Noctalia v5, using home-manager's built-in module and the nixpkgs package (prebuilt).
# Options: https://docs.noctalia.dev/noctalia/configuration/
let
  mono = "BlexMono Nerd Font";
in
{
  programs.noctalia = {
    enable = true;

    settings = {
      shell = {
        font_family = "IBM Plex Sans";
        corner_radius_scale = 0.2;
        avatar_path = "/home/cc/Pictures/flower_purple.jpg";
        date_format = "%A, %B %-d";
        panel.borders = false;
      };

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Gruvbox";
      };

      wallpaper = {
        enabled = true;
        default.path = "/home/cc/Pictures/pacific-coast-1961.jpg";
      };

      location.address = "Oulu, Finland";

      battery.warning_threshold = 30;

      bar = {
        order = [ "main" ];
        main = {
          position = "right";
          thickness = 30;
          capsule = false;
          start = [ "control-center" "network" "bluetooth" ];
          center = [ "workspaces" ];
          end = [ "battery" "clock" ];
        };
      };

      widget = {
        control-center.custom_image =
          "${pkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png";
        network.show_label = false;
        workspaces = {
          show_labels = false;
          hide_when_empty = false;
        };
        battery.peek = true; # percentage on hover
        clock = {
          format = "{:%H:%M}";
          vertical_format = "{:%H\n%M}";
          color = "primary";
          font_family = mono;
        };
      };
    };

  };
}
