{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    alacritty.enable = lib.mkEnableOption "Enable Alacritty";
  };

  config = lib.mkIf config.alacritty.enable {
    programs.alacritty = {
      enable = true;

      settings = {
        font.normal.family = "JetBrains Mono";
      };
    };
  };
}
