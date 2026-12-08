{ config, lib, inputs, pkgs, ... }: {
  options = {
    vscode.enable = lib.mkEnableOption "Enable Visual Studio Code";
  };

  config = lib.mkIf config.vscode.enable {
    programs.vscode = {
      enable = true;

      profiles.default.extensions = with pkgs.vscode-extensions; [
        vscodevim.vim
        ms-python.python
        jnoortheen.nix-ide
        ms-vscode.cmake-tools
        ms-azuretools.vscode-docker
        ms-vscode-remote.remote-ssh
        ms-vscode.cpptools
        yzhang.markdown-all-in-one
      ];

      package = pkgs.vscode.fhsWithPackages (
        ps: with ps; [
          rustup
          zlib
          openssl.dev
          pkg-config
        ]
      );
    };
  };
}