{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    kitty.enable = lib.mkEnableOption "Enable Kitty";
  };

  config = lib.mkIf config.kitty.enable {
    programs.kitty = {
      enable = true;
      settings = {
        cursor_trail = 2;
      };
    };
  };
}
