{
  config,
  osConfig,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  # Hyprland Configurations
  config = lib.mkIf osConfig.hyprland.enable {
    xdg.configFile."hypr" = {
      source = ./hypr;
      recursive = true;
    };

    #
    xdg.configFile."ashell" = {
      source = ./ashell;
      recursive = true;
    };
  };
}
