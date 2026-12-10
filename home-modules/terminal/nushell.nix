{ config, lib, inputs, pkgs, ... }: {
  options = {
    nushell.enable = lib.mkEnableOption "Enable NuShell";
  };

  config = lib.mkIf config.nushell.enable {
    programs.nushell.enable = true; 

    # Start Nushell on Bash initialization
    programs.bash.initExtra = ''
      if ! [ "$TERM" = "dumb" ] && [ -z "$BASH_EXECUTION_STRING" ]; then
        exec nu
      fi
    '';
  };
}
