{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    zoxide.enable = lib.mkEnableOption "Enable Zoxide";
  };

  # Zoxide configurations
  config = lib.mkIf config.zoxide.enable {
    programs.zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableNushellIntegration = true;

      options = [
        "--cmd cd"
      ];
    };
  };
}
