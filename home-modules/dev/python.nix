{ config, lib, inputs, pkgs, ... }: {
  options = {
    python.enable = lib.mkEnableOption "Enable Python";
  };

  config = lib.mkIf config.python.enable {
    home.packages = with pkgs; [
      (python3.withPackages (python-pkgs: with python-pkgs; [
        pandas
        requests
      ]))
      ruff
      ty
      pipenv
      uv
    ];
  };
}