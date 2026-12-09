{ config, lib, pkgs, ... }:

{
  imports = [ 
      ./hardware-configuration.nix   
  ];
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.enable = true; 
  services.getty.autologinUser = "nate";
  networking.hostName="dell-3040-1-agh";
  security.sudo.wheelNeedsPassword = false; 

  sops = { 
    defaultSopsFile = ../../secrets.yaml; 
	age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ]; 
    secrets = {
	  "3040-1_ts_auth_key" = {}; 
    };
  };  
  services.adguardhome = { 
      enable = true; 
      openFirewall = true;
      mutableSettings = true; 
      settings.adguardhome = {
         host = "0.0.0.0"; 
         port = 80; 
	  }; 
  };

  networking.firewall.allowedUDPPorts = [ 53 ]; 

  services.tailscale = { 
	 enable = true; 
	 extraUpFlags = [ "--advertise-routes=192.168.1.0/24" ]; 
	 authKeyFile = config.sops.secrets."3040-1_ts_auth_key".path; 
  }; 

  system.stateVersion = "25.11"; # Did you read the comment?
}
