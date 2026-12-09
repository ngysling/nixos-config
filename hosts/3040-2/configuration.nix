{ pkgs, config, modulesPath, lib, ... }: {  
  imports = [ 
    ./hardware-configuration.nix
  ]; 
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.enable = true;
  services.getty.autologinUser = "nate";
  boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
  security.sudo.wheelNeedsPassword = false;

  sops.secrets."3040-2_ts_auth_key" = {}; 
  sops.secrets.cloudflare_api_key = {}; 
 
  sops = { 
    defaultSopsFile = ../../secrets.yaml; 
	age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ]; 
    secrets = {
	  3040-2_ts_auth_key = {}; 
	  cloudflare_api_key = {}; 
	  base_fqdn = {}; 
    };

    templates."Caddyfile" = { 
      owner = config.services.caddy.user; 
      group = config.services.caddy.group;
      content = ''
        (cloudflare) { 
           tls { 
      	   dns cloudflare ${config.sops.placeholder.cloudflare_api_key}
           } 
        }
 
        bw.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:4921
          import cloudflare
        }
        radarr.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:7878
          import cloudflare
        }
        sonarr.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:8989
          import cloudflare
        }
        prowlarr.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:9696
          import cloudflare
        }
        traefik.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:8080
          import cloudflare
        }
        qbittorrent.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:8008
          import cloudflare
        }
        agh.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.101:3000
          import cloudflare
        }
        cal.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:8081
          import cloudflare
        }
        octopi.internal.${config.sops.placeholder.base_fqdn} { 
      	reverse_proxy http://192.168.1.130
      	import cloudflare
        }
        kuma.internal.${config.sops.placeholder.base_fqdn} { 
          reverse_proxy http://192.168.1.140:4000
      	import cloudflare
        } 
      '';
    }; 
  }; 

  services.tailscale = { 
	 enable = true; 
	 extraUpFlags = [ "--advertise-routes=192.168.1.0/24" ]; 
	 authKeyFile = config.sops.secrets."3040-2_ts_auth_key".path; 
  }; 

  services.caddy = {
    enable = true;
    package = pkgs.caddy.withPlugins {
      plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
	  hash = "sha256-rpvV/CHi6aqTqJbMtoSDuOUIENkhOdXwbOiXtOkJEmw="; 
	}; 
    configFile = config.sops.templates."Caddyfile".path; 
  }; 
}

