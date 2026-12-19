{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./hyprland.nix
    ./niri.nix
  ];

  hyprland.enable = lib.mkDefault false;
  niri.enable = lib.mkDefault false;
}
