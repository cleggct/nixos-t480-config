{ pkgs, inputs, ... }:

{
  home.stateVersion = "25.11";

  imports = [
    inputs.catppuccin.homeModules.catppuccin
    inputs.noctalia.homeModules.default
    # inputs.textfox.homeManagerModules.default
    ./modules/home-manager/firefox.nix
    ./modules/home-manager/gtk.nix
    ./modules/nixos/catppuccin.nix
    ./modules/home-manager/git.nix
    ./modules/home-manager/helix.nix
    ./modules/home-manager/kitty.nix
    ./modules/home-manager/niri.nix
    ./modules/home-manager/noctalia.nix
  ];

  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
    accent = "lavender";
  };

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
