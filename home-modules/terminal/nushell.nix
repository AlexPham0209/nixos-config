{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    nushell.enable = lib.mkEnableOption "Enable NuShell";
  };

  config = lib.mkIf config.nushell.enable {
    programs.nushell = {
      enable = true;
      loadSessionVariables = true;
      shellAliases = {
        rebuild = "sudo nixos-rebuild switch --flake ~/nix";
      };
    };

    # Start Nushell on Bash initialization
    programs.bash.initExtra = ''
      if ! [ "$TERM" = "dumb" ] && [ -z "$BASH_EXECUTION_STRING" ]; then
        exec nu
      fi
    '';

    programs.carapace = {
      enable = true;
      enableNushellIntegration = true;
    };
  };
}
