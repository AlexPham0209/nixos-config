{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./minecraft.nix
    ./celeste.nix
  ];

  celeste.enable = lib.mkDefault false;
  minecraft.enable = lib.mkDefault false;
}
