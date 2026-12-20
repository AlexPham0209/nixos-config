{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    firefox.enable = lib.mkEnableOption "Enable Firefox";
  };

  config = lib.mkIf config.firefox.enable {
    programs.firefox = {
      enable = true;
    };
  };
}
