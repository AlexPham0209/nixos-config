{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./discord.nix
    ./spotify.nix
  ];

  discord.enable = lib.mkDefault true;
  spotify.enable = lib.mkDefault true;
}