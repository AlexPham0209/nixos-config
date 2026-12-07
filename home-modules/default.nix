{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./git.nix
    ./discord.nix
    ./spotify.nix
    ./art
    ./dev
    ./games
  ];

  git.enable = lib.mkDefault true;
  discord.enable = lib.mkDefault true;
}