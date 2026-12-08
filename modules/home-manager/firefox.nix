{ pkgs, ... }:
let
  # Gruvbox Dark theme for the Firefox Color extension
  rgb = r: g: b: { inherit r g b; };
  bg0h = rgb 29 32 33;    # #1d2021
  bg0 = rgb 40 40 40;     # #282828
  bg1 = rgb 60 56 54;     # #3c3836
  bg2 = rgb 80 73 69;     # #504945
  fg = rgb 235 219 178;   # #ebdbb2
  green = rgb 184 187 38; # #b8bb26
  yellow = rgb 250 189 47; # #fabd2f
  gruvboxTheme = {
    title = "Gruvbox Dark";
    images = { additional_backgrounds = [ ]; custom_backgrounds = [ ]; };
    colors = {
      frame = bg0h;
      frame_inactive = bg0h;
      tab_background_text = fg;
      tab_selected = bg0;
      tab_text = fg;
      tab_line = green;
      tab_loading = green;
      tab_background_separator = bg2;
      toolbar = bg0;
      toolbar_text = fg;
      toolbar_bottom_separator = bg0;
      toolbar_vertical_separator = bg2;
      toolbar_field = bg1;
      toolbar_field_text = fg;
      toolbar_field_border = bg1;
      toolbar_field_focus = bg1;
      toolbar_field_border_focus = green;
      toolbar_field_highlight = green;
      toolbar_field_highlight_text = bg0h;
      toolbar_field_separator = bg2;
      button_background_active = bg2;
      icons = fg;
      icons_attention = yellow;
      ntp_background = bg0h;
      ntp_text = fg;
      popup = bg0;
      popup_text = fg;
      popup_border = bg2;
      popup_highlight = bg2;
      popup_highlight_text = fg;
      sidebar = bg0;
      sidebar_text = fg;
      sidebar_border = bg2;
      sidebar_highlight = green;
      sidebar_highlight_text = bg0h;
    };
  };
in
{
  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox"; # keep existing profile location

    profiles = {
      default = {
        id = 0;
        name = "default";
        isDefault = true;

        settings = {
          
        };

        search = {
          force = true;
          default = "google";
          order = [ "google" ];
          engines = {
            "Nix Packages" = {
              urls = [{
                template = "https://search.nixos.org/packages";
                params = [
                  { name = "type"; value = "packages"; }
                  { name = "query"; value = "{searchTerms}"; }
                ];
              }];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = [ "@np" ];
            };
            "NixOS Wiki" = {
              urls = [{ template = "https://nixos.wiki/index.php?search={searchTerms}"; }];
              icon = "https://nixos.wiki/favicon.png";
              updateInterval = 24 * 60 * 60 * 1000; # every day
              definedAliases = [ "@nw" ];
            };
            "bing".metaData.hidden = true;
            "google".metaData.alias = "@g"; # builtin engines only support specifying one additional alias
          };
        };
        extensions = {
          force = true;
          packages = with pkgs.nur.repos.rycee.firefox-addons; [
            ublock-origin
            onepassword-password-manager
            firefox-color # applies the Gruvbox theme below
          ];
          settings."FirefoxColor@mozilla.com" = {
            force = true;
            settings = {
              firstRunDone = true;
              theme = gruvboxTheme;
            };
          };
        };
      };
    };
  };
}
