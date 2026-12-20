{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./yazi.nix
  ];

  yazi.enable = lib.mkDefault true;
}
