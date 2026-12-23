{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./blender.nix
  ];

  blender.enable = lib.mkDefault false;
}
