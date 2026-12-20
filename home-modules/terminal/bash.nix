{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    bash.enable = lib.mkEnableOption "Enable Bash";
  };

  # Bash configurations
  config = lib.mkIf config.bash.enable {
    programs.bash.enable = true;
    home.sessionVariables = {
      EDITOR = "vim";
    };
  };
}
