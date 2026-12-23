{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./discord.nix
    ./spotify.nix
    ./firefox.nix
  ];

  discord.enable = lib.mkDefault false;
  spotify.enable = lib.mkDefault false;
  firefox.enable = lib.mkDefault false;
}
