{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    tmux.enable = lib.mkEnableOption "Enable Tmux";
  };

  # Zoxide configurations
  config = lib.mkIf config.tmux.enable {
    programs.tmux = {
      enable = true;
    };
  };
}
