/**
  Grub Bootloader Configurations
 */
{ config, lib, ... }: {
  options = {
    network.enable = lib.mkEnableOption "Enable network settings";
    network.enable_proxy = lib.mkEnableOption "Enable proxy"; 
  }; 

  config = lib.mkIf config.network.enable {
    networking.networkmanager.enable = true;
    networking.hostName = "nixos"; 
    networking.wireless.enable = true;
    networking.firewall.enable = true;

    # Enable network proxy
    networking.proxy = lib.mkIf config.network.enable_proxy {
      default = "http://user:password@proxy:port/";
      noProxy = "127.0.0.1,localhost,internal.domain"; 
    };
  };
}