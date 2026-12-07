{ config, lib, inputs, pkgs, ... }: {
  options = {
    git.enable = lib.mkEnableOption "Use Git configurations";
  };

  config = lib.mkIf config.git.enable {
    programs.git = {
        enable = true;
        settings.user = {
          name = "Alex Pham";
          email = "alexlpham0209@gmail.com";
        };
    };
  };
}