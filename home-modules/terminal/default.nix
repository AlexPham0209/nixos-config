{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./bash.nix
    ./nushell.nix
    ./alacritty.nix
  ];

  nushell.enable = lib.mkDefault true;
  bash.enable = lib.mkDefault true;
  alacritty.enable = lib.mkDefault true;
}
