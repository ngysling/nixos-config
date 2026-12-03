{ pkgs, ... }:
{
  services.baikal = {
    enable = true;
    # Runs by default as baikal:baikal
  };
  services.nginx.virtualHosts."baikal".listen = [
      { addr = "0.0.0.0"; port = 8081; }
  ];
  networking.firewall.allowedTCPPorts = [ 8081 ]; 
  # like vw not a huge fan but it works so
}
