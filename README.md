## nixos config

A nix flake that holds all of the system configurations. Only my homelab right now, but eventually I will get clients in here. 

## Configurations & Modules

Name                    | Description
----------------------- | -----------
[Hosts](./hosts)	    | Host specific configurations (system-wide & Home-Manager)
[Profiles](./profiles)  | Shared configurations between multiple hosts

## Hosts

Name                                        | Description
------------------------------------------- | -----------
[repono](./hosts/repono) 	                    | Main homelab storage and light services 
[dell-3040-2](./hosts/3040-2) 	                    | Internal reverse proxy and ingress
[dell-3040-1](./hosts/3040-1) 	                    | Internal DNS 




