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
    home.file.".config/hypr" = {
      source = ./config;
      recursive = true;
    };
  };
}
