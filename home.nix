{
  config,
  pkgs,
  inputs,
  ...
}:
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  imports = [
    ./home-modules
  ];

  home.username = "alex";
  home.homeDirectory = "/home/alex";

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    (pkgs.writeShellScriptBin "my-hello" ''
      echo "Hello, ${config.home.username}!"
    '')
  ];

  home.file = {

  };

  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
}
