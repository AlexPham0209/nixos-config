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
      source = ./config;
      recursive = true;
    };
  };
}
