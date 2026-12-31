{ config, pkgs, ... }:

{
  virtualisation.oci-containers = {
    backend = "podman"; # or "docker"

    containers.immich-folder-album-creator = {
      image = "salvoxia/immich-folder-album-creator:latest";
      autoStart = true;

      environment = {
        API_URL = "http://127.0.0.1:2283/api"; # Match your services.immich.port
        ROOT_PATH = "/var/lib/immich-external"; # Exact External Library path in Immich
        CRON_EXPRESSION = "0 * * * *"; # Re-sync every hour
        ALBUM_LEVELS = "1"; # Increase (e.g., 2) for nested folders
        RUN_IMMEDIATELY = "true";
        TZ = "America/New_York";
      };

      environmentFiles = [
        "/var/lib/immich-folder-album-creator/env"
      ];

      extraOptions = [ "--network=host" ];
    };
  };
}
