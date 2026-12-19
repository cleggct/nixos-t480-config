{ pkgs, config, ... }:

let
  noctalia = cmd: [
    "noctalia" "msg"
  ] ++ (pkgs.lib.splitString " " cmd);
in
{
  programs.niri = {
    package = pkgs.niri; # from nixpkgs; niri-flake builds are stale
    settings = {
      overview = {
        # backdrop-color = "#11111b";
      };
      layout = {
        always-center-single-column = true;
        empty-workspace-above-first = true;
        focus-ring = {
          enable = true;
          width = 1;
          active = {
            gradient = {
              from = "#b8bb26";  # gruvbox green
              to = "#fabd2f";    # gruvbox yellow
              angle = 45;        # gradient angle in degrees
              relative-to = "window";  # or "workspace"
            };
          };
        };
        border = {
          enable = true;
          width = 2;
          active = { color = "#b8bb26"; }; # gruvbox green
          inactive = { color = "#b8bb26"; }; # gruvbox green
        };
        # Set transparent workspace background color so you see the backdrop at all times.
        background-color = "transparent";
      };
      layer-rules = [
        {
          matches = [
            { namespace="^noctalia-wallpaper"; }
          ];
          place-within-backdrop = true;
        }
      ];
      window-rules = [
        {
          # Noctalia settings window floats
          matches = [ { app-id = "^dev\\.noctalia\\.Noctalia$"; } ];
          open-floating = true;
          default-column-width = { fixed = 1080; };
          default-window-height = { fixed = 920; };
        }
        {
          geometry-corner-radius = {
            top-left = 6.0;
            top-right = 6.0;
            bottom-left = 6.0;
            bottom-right = 6.0;
          };
          clip-to-geometry = true;
        }
        {
          # Shadow and offset ONLY for active windows
          matches = [
            { is-active = true; }
          ];
          shadow = {
            enable = true;
            softness = 25.0;
            spread = 7.0;
            offset = {
              x = 1.0;
              y = 1.0;
            };
          };
        }
        {
          # Inactive windows - subtle or no shadow
          matches = [
            { is-active = false; }
          ];
          shadow = {
            enable = true;
            softness = 30.0;
            spread = 5.0;
            offset = {
              x = 1.0;
              y = 1.0;
            };
          };
        }
        {
          matches = [
            { app-id = "^com\\.mitchellh\\.ghostty$"; }
          ];
          
          
          # Fix transparency for ghostty
          draw-border-with-background = false;
        }
      ];
      input = {
        focus-follows-mouse.enable = true;
        touchpad = {
          tap = true;
          dwt = true;
          natural-scroll = true;
      
          # Try adjusting these for gesture sensitivity:
          accel-speed = 0.35;  # -1.0 to 1.0, higher = faster/more sensitive
          accel-profile = "adaptive";  # or "flat"
          # libinput only adds a middle-click zone (bottom centre) when this is off.
          # On: bottom-left = left, bottom-right = right, both together = middle.
          middle-emulation = true;
        };
      };
      binds = with config.lib.niri.actions; {
        # Launch applications
        "Mod+Return".action.spawn = [ "ghostty" ];
        "Mod+D".action.spawn = noctalia "panel-toggle launcher";
        
        # Window management
        "Mod+Q".action.close-window = [];
        "Mod+F".action.fullscreen-window = [];

        # Overview
        "Mod+Tab".action.toggle-overview = [];
        
        # Focus windows (vim keys)
        "Mod+H".action.focus-column-left = [];
        "Mod+L".action.focus-column-right = [];
        "Mod+J".action.focus-window-down = [];
        "Mod+K".action.focus-window-up = [];
        
        # Move windows (vim keys)radius
        "Mod+Shift+H".action.move-column-left = [];
        "Mod+Shift+L".action.move-column-right = [];
        "Mod+Shift+J".action.move-window-down = [];
        "Mod+Shift+K".action.move-window-up = [];
        
        # Resize windows
        "Mod+Ctrl+H".action.set-column-width = "-10%";
        "Mod+Ctrl+L".action.set-column-width = "+10%";
        "Mod+Ctrl+J".action.set-window-height = "-10%";
        "Mod+Ctrl+K".action.set-window-height = "+10%";
        
        # Workspaces
        "Mod+1".action.focus-workspace = 1;
        "Mod+2".action.focus-workspace = 2;
        "Mod+3".action.focus-workspace = 3;
        "Mod+4".action.focus-workspace = 4;
        "Mod+5".action.focus-workspace = 5;
        
        # Move to workspace
        "Mod+Shift+1".action.move-column-to-workspace = 1;
        "Mod+Shift+2".action.move-column-to-workspace = 2;
        "Mod+Shift+3".action.move-column-to-workspace = 3;
        "Mod+Shift+4".action.move-column-to-workspace = 4;
        "Mod+Shift+5".action.move-column-to-workspace = 5;
        
        # Scroll through workspaces
        "Mod+U".action.focus-workspace-down = [];
        "Mod+I".action.focus-workspace-up = [];
        "Mod+Shift+U".action.move-column-to-workspace-down = [];
        "Mod+Shift+I".action.move-column-to-workspace-up = [];
        
        # Screenshots
        "Print".action.screenshot = [];
        "Shift+Print".action.screenshot-screen = [];
        "Ctrl+Print".action.screenshot-window = [];

        # System controls (Noctalia integration)
        "Mod+Escape".action.spawn = noctalia "session lock";
        "XF86AudioLowerVolume".action.spawn = noctalia "volume-down";
        "XF86AudioRaiseVolume".action.spawn = noctalia "volume-up";
        "XF86AudioMute".action.spawn = noctalia "volume-mute";
        "XF86MonBrightnessDown".action.spawn = noctalia "brightness-down";
        "XF86MonBrightnessUp".action.spawn = noctalia "brightness-up";
        
        # Exit niri
        "Mod+Shift+E".action.quit = [];
      };
      spawn-at-startup = [
        {
          command = [
            "noctalia"
          ];
        }
      ];
      environment = {
        "NIXOS_OZONE_WL" = "1";  # For electron apps
      };
      debug = {
        honor-xdg-activation-with-invalid-serial = [];
      };
    };
  };
}
