{ config, lib, inputs, pkgs, ... }: {
  options = {
    rust.enable = lib.mkEnableOption "Enable Rust";
  };

  config = lib.mkIf config.rust.enable {
    home.packages = with pkgs; [
      cargo
      clippy
      rustc
      rustfmt
    ];
  };
}