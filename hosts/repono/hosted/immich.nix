{ ... }:

{
  services.immich = {
    enable = true;
    host = "127.0.0.1";
    port = 2283;
    # default is /var/lib/immich. 
    mediaLocation = "/mnt/tank/pictures/immich";
    machine-learning.enable = true;
    accelerationDevices = [ "/dev/dri/renderD128" ];
  };
  users.users.immich.extraGroups = [ "video" "render" ];
}
