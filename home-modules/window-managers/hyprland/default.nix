{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  # Hyprland Configurations
  options = {
    hyprland.enable = lib.mkEnableOption "Enable Hyprland";
  };

  config = lib.mkIf config.hyprland.enable {
    xdg.configFile."hypr" = {
      source = ./hypr;
      recursive = true;
    };

    xdg.configFile."ashell" = {
      source = ./ashell;
      recursive = true;
    };
  };
}
