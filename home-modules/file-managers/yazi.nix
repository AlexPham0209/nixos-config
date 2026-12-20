{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    yazi.enable = lib.mkEnableOption "Enable Yazi File Manager";
  };

  config = lib.mkIf config.yazi.enable {
    programs.yazi = {
      enable = true;
      enableBashIntegration = true;
      enableNushellIntegration = true;
      shellWrapperName = "y";
    };
  };
}
