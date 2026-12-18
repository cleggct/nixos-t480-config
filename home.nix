{ pkgs, inputs, ... }:

{
  home.stateVersion = "25.11";

  imports = [
    # inputs.textfox.homeManagerModules.default
    ./modules/home-manager/firefox.nix
    ./modules/home-manager/gtk.nix
    ./modules/home-manager/git.nix
    ./modules/home-manager/helix.nix
    ./modules/home-manager/ghostty.nix
    ./modules/home-manager/shell.nix
    ./modules/home-manager/zed.nix
    ./modules/home-manager/niri.nix
    ./modules/home-manager/noctalia.nix
  ];


  # textfox = {
  #   enable = true;
  #   # Replace with the names of profiles, defined in home-manager, or find existing ones in `about:profiles`
  #   profiles = ["default"];
  #   config = {
  #       # Optional config
  #   };
  # };

  programs.bash = {                                   
    enable = true;                                    
    shellAliases = {                                  
      claude = "nix develop /etc/nixos/shells/claude --command claude";                                  
    };                                                
  };
  
  home.packages = with pkgs; [
    htop
    bat
    ripgrep
    mesa-demos
    gh
    wl-clipboard
    fastfetch
    fuzzel
    nvtop
    nixos-icons
  ];
}
