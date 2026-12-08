{ pkgs, ... }:
# Gruvbox Dark (green accent, matching Noctalia's built-in Gruvbox) for GTK3/GTK4/libadwaita
# apps such as Nautilus, via libadwaita named color overrides.
let
  css = ''
    @define-color accent_color #b8bb26;
    @define-color accent_bg_color #98971a;
    @define-color accent_fg_color #1d2021;

    @define-color destructive_color #fb4934;
    @define-color destructive_bg_color #cc241d;
    @define-color destructive_fg_color #fbf1c7;
    @define-color success_color #b8bb26;
    @define-color success_bg_color #98971a;
    @define-color success_fg_color #1d2021;
    @define-color warning_color #fabd2f;
    @define-color warning_bg_color #d79921;
    @define-color warning_fg_color #1d2021;
    @define-color error_color #fb4934;
    @define-color error_bg_color #cc241d;
    @define-color error_fg_color #fbf1c7;

    @define-color window_bg_color #282828;
    @define-color window_fg_color #ebdbb2;
    @define-color view_bg_color #282828;
    @define-color view_fg_color #ebdbb2;

    @define-color headerbar_bg_color #1d2021;
    @define-color headerbar_fg_color #ebdbb2;
    @define-color headerbar_border_color #3c3836;
    @define-color headerbar_backdrop_color #1d2021;
    @define-color headerbar_shade_color rgba(0, 0, 0, 0.36);

    @define-color sidebar_bg_color #1d2021;
    @define-color sidebar_fg_color #ebdbb2;
    @define-color sidebar_backdrop_color #1d2021;
    @define-color sidebar_shade_color rgba(0, 0, 0, 0.36);
    @define-color secondary_sidebar_bg_color #1d2021;
    @define-color secondary_sidebar_fg_color #ebdbb2;
    @define-color secondary_sidebar_backdrop_color #1d2021;

    @define-color card_bg_color #3c3836;
    @define-color card_fg_color #ebdbb2;
    @define-color card_shade_color rgba(0, 0, 0, 0.36);
    @define-color dialog_bg_color #3c3836;
    @define-color dialog_fg_color #ebdbb2;
    @define-color popover_bg_color #3c3836;
    @define-color popover_fg_color #ebdbb2;
    @define-color thumbnail_bg_color #3c3836;
    @define-color thumbnail_fg_color #ebdbb2;

    @define-color shade_color rgba(0, 0, 0, 0.36);
    @define-color scrollbar_outline_color rgba(0, 0, 0, 0.5);
  '';
in
{
  gtk = {
    enable = true;
    gtk3.extraCss = css;
    gtk4.extraCss = css;
    iconTheme = {
      package = pkgs.gruvbox-plus-icons;
      name = "Gruvbox-Plus-Dark";
    };
  };

  # Tell libadwaita / portals (and websites in Firefox) to use dark mode
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}
