{ pkgs, ... }:
{
  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
    accent = "lavender";  # or "mauve", "blue", etc.
  };
}
