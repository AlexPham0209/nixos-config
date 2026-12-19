{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./grub.nix
    ./graphics.nix
    ./audio.nix
    ./users.nix
    ./network.nix
    ./window-managers
  ];

  grub.enable = lib.mkDefault true;
  graphics.nvidia.enable = lib.mkDefault true;
  audio.enable = lib.mkDefault true;
  network.enable = lib.mkDefault true;
}
