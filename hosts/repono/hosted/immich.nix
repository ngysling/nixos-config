{ pkgs, ... }:

{
  services.immich = {
    enable = true;
    host = "127.0.0.1";
    port = 2283;
    # default is /var/lib/immich. 
    mediaLocation = "/mnt/tank/pictures/immich";
    machine-learning.enable = true;
    accelerationDevices = [ "/dev/dri/renderD128" ];
    environment.LIBVA_DRIVER_NAME = "iHD"; 
  };

  users.users.immich.extraGroups = [ "video" "render" "media" ];

  hardware.graphics = { 
    enable = true;
    extraPackages = with pkgs; [ intel-compute-runtime-legacy1 ]; # needed to get iGPU working
  }; 
}
