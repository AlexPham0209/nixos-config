{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./bash.nix
    ./nushell.nix
  ];

  nushell.enable = lib.mkDefault true;
  bash.enable = lib.mkDefault true;
}