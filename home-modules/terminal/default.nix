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
    ./zoxide.nix
    ./tmux.nix
    ./kitty.nix
  ];

  nushell.enable = lib.mkDefault true;
  bash.enable = lib.mkDefault true;
  alacritty.enable = lib.mkDefault true;
  zoxide.enable = lib.mkDefault true;
  tmux.enable = lib.mkDefault true;
  kitty.enable = lib.mkDefault true;
}
