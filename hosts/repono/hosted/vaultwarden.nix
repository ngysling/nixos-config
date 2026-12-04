{ config, ... }:
{
  sops.secrets."vaultwarden_admin_token" = { };
  sops.secrets."vaultwarden_fqdn" = { }; 

  sops.templates."vaultwarden.env".content = ''
    DOMAIN=https://${config.sops.placeholder."vaultwarden_fqdn"}
    ADMIN_TOKEN='${config.sops.placeholder."vaultwarden_admin_token"}' 
  '';

  services.vaultwarden = {
    enable = true;
    dbBackend = "sqlite";
    backupDir = "/var/backup/vaultwarden";
    environmentFile = config.sops.templates."vaultwarden.env".path;
    config = {
      # ROCKET_ADDRESS = "127.0.0.1";
      ROCKET_ADDRESS = "0.0.0.0"; 
      ROCKET_PORT = 4921;
      SIGNUPS_ALLOWED = false;
      WEBSOCKET_ENABLED = true;
      WEB_VAULT_ENABLED = true; 
      INVITATIONS_ALLOWED = false; 
    };
  };
  networking.firewall.allowedTCPPorts = [ 4921 ]; 
  # this service skips traefik. 
  # not a huge fan of this, but I'm not sure how to handle the routing otherwise off the top of my head.

  systemd.tmpfiles.rules = [
    "d /var/backup/vaultwarden 0700 vaultwarden vaultwarden -"
  ];
}
