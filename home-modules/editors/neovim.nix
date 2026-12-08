{ config, lib, inputs, pkgs, ... }: {
  options = {
    neovim.enable = lib.mkEnableOption "Enable Neovim";
  };

  config = lib.mkIf config.neovim.enable {
    programs.neovim = {
      enable = true;
      extraConfig = ''
        
      '';
    };
  };
}