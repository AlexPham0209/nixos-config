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

  celeste.enable = lib.mkDefault true;
  minecraft.enable = lib.mkDefault true;
}
