{ config, lib, ... }: {
  options = {
    git.enable = lib.mkEnableOption "Use Git configurations";
  };

  config = {
    programs.git = {
        enable = true;
        settings.user = {
          name = "Alex Pham";
          email = "alexlpham0209@gmail.com";
        };
    };
  };
}