{ pkgs, ... }:
{
  services.baikal = {
    enable = true;
    # Runs by default as baikal:baikal
  };
  services.nginx.virtualHosts."baikal".listen = [
      { addr = "127.0.0.1"; port = 8081; }
  ];
}
