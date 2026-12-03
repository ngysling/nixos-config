{ config, lib, ... }:
let
  ph = config.sops.placeholder;
  # name -> traefik service
  # add a simple service name here
  routed = {
    baikal = "baikal";             # defined below
    clipface = "clipface@docker";  # defined by container labels
    plex = "plex@docker";
#    vaultwarden = "vaultwarden"; 
  };

  routers = lib.mapAttrs (name: service: {
    rule = "Host(`${ph."${name}_fqdn"}`)";
    entryPoints = [ "websecure" ];
    tls.certResolver = "letsencrypt";
    inherit service;
  }) routed;
in
{
  sops.secrets = lib.mapAttrs' (
    name: _: lib.nameValuePair "${name}_fqdn" { owner = "traefik"; }
  ) routed;

  sops.templates."traefik-routers.yml" = {
    owner = "traefik";
    path = "/var/lib/traefik/routers.yml";
    # and then add its server backend here. also remember to add service_fqdn to sops
    content = builtins.toJSON {
      http = {
        inherit routers;
        services.baikal.loadBalancer.servers = [ { url = "http://127.0.0.1:8081"; } ];
#        services.vaultwarden.loadBalancer.servers = [ { url = "http://127.0.0.1:4921"; }]; 
      };
      tls.options.default.minVersion = "VersionTLS12";
    };
  };
  systemd.services.traefik.serviceConfig.SupplementaryGroups = [ "docker" ]; 
  services.traefik = {
    enable = true;
    dynamicConfigFile = config.sops.templates."traefik-routers.yml".path;

    staticConfigOptions = {
      api = {
        dashboard = true;
        insecure = true;
      };

      entryPoints = {
        web = {
          address = ":80";
          http.redirections.entryPoint = {
            to = "websecure";
            scheme = "https";
          };
          proxyProtocol.trustedIPs = [ "10.1.10.1/32" ];
        };
        websecure = {
          address = ":443";
          http.tls.certResolver = "letsencrypt";
          proxyProtocol.trustedIPs = [ "10.1.10.1/32" ];
        };
      };

      providers.docker = {
        endpoint = "unix:///var/run/docker.sock";
        exposedByDefault = false;
	defaultRule = "";
      };

      certificatesResolvers.letsencrypt.acme = {
        storage = "/var/lib/traefik/acme.json";
        tlsChallenge = { };
      };

      accessLog = {
        filePath = "/var/log/traefik/access.log";
        filters.statusCodes = [ "400-499" ];
      };
    };
  };

  systemd.services.traefik.serviceConfig.LogsDirectory = "traefik";
  networking.firewall.allowedTCPPorts = [ 80 443 ];
}
