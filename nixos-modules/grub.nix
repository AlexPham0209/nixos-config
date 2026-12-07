/**
  Grub Bootloader Configurations
 */
{ config, lib, inputs, pkgs, ... }: {
  options = {
    grub.enable = lib.mkEnableOption "Enable GRUB Bootloader";
  }; 

  config = lib.mkIf config.grub.enable {
    boot.loader = {
      grub = {   
        enable = true;
        device = "nodev";
        efiSupport = true;
        useOSProber = true;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}