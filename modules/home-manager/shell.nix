{ ... }:
# Interactive shell: fish + atuin (history) + zoxide (jump to dirs) + starship (prompt) + fzf,
# plus zellij (terminal multiplexer). bash stays the login shell; ghostty launches fish.
{
  programs.fish = {
    enable = true;
    shellAliases = {
      claude = "nix develop /etc/nixos/shells/claude --command claude";
    };
    interactiveShellInit = ''
      set -g fish_greeting # no welcome message
    '';
  };

  # Searchable shell history on Ctrl+R (Up arrow keeps fish's own history)
  programs.atuin = {
    enable = true;
    flags = [ "--disable-up-arrow" ];
    settings = {
      style = "compact";
      inline_height = 20;
      filter_mode_shell_up_key_binding = "directory";
    };
  };

  # `z <part of dir name>` jumps to frequently used directories
  programs.zoxide.enable = true;

  # Fuzzy finder: Ctrl+T files, Alt+C directories
  programs.fzf = {
    enable = true;
    historyWidget.command = ""; # leave Ctrl+R to atuin
  };

  programs.starship = {
    enable = true;
    presets = [ "gruvbox-rainbow" ];
  };

  programs.zellij = {
    enable = true;
    settings = {
      theme = "gruvbox-dark";
      show_startup_tips = false;
    };
  };
}
