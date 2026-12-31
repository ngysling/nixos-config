{ pkgs, ... }: 
{
  imports = [ 
    ./samba.nix
    ./wireguard.nix
    ./maintenance.nix
    ./baikal.nix
    ./traefik.nix
    ./vaultwarden.nix
    ./immich.nix
    ./kuma.nix
    ./immich-album-helper.nix
  ]; 
}
