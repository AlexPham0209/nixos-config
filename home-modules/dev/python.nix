{ config, lib, inputs, pkgs, ... }: {
  options = {
    python.enable = lib.mkEnableOption "Enable Python";
  };

  config = lib.mkIf config.python.enable {
    home.packages = with pkgs; [
      python3
      uv
    ];
  };
}