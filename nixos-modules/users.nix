{ config, pkgs, lib, ... }: {
  options = {
  
  }; 

  config = {
    users.users = {
      # Alex user account
      alex = {
  	    isNormalUser = true;
        description = "alex";
        extraGroups = [ "networkmanager" "wheel" ];
      };
    };
  };
}