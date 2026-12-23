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
    ./yazi.nix
  ];

  nushell.enable = lib.mkDefault false;
  bash.enable = lib.mkDefault false;
  alacritty.enable = lib.mkDefault false;
  zoxide.enable = lib.mkDefault false;
  tmux.enable = lib.mkDefault false;
  kitty.enable = lib.mkDefault false;
  yazi.enable = lib.mkDefault false;

}
