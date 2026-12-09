{
  inputs = { 
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11"; 
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    sops-nix.url = "github:Mic92/sops-nix"; 
  }; 

  outputs = { self, nixpkgs, nixpkgs-unstable, sops-nix, ...}@inputs: 
  let system = "x86_64-linux"; in { 
    nixosConfigurations.repono = nixpkgs.lib.nixosSystem { 
      inherit system;
      specialArgs = { 
        pkgs-unstable = import nixpkgs-unstable { 
          inherit system; 
          config.allowUnfree = true; 
        }; 
      }; 
      modules = [ 
        ./hosts/repono
        sops-nix.nixosModules.sops
      ]; 
    }; 
	nixosConfigurations.dell-3040-2-caddy = nixpkgs.lib.nixosSystem { 
	  inherit system;
	  modules = [ 
	    ./hosts/base.nix
	    ./hosts/3040-2/configuration.nix
		sops-nix.nixosModules.sops
		{
		  system.stateVersion = "25.11"; 
		  networking.hostName = "dell-3040-2-caddy"; 
		}
	  ]; 
    };
	nixosConfigurations.dell-3040-1-agh = nixpkgs.lib.nixosSystem { 
	  inherit system;
	  modules = [ 
	    ./hosts/base.nix
	    ./hosts/3040-1/configuration.nix
		sops-nix.nixosModules.sops
		{
		  system.stateVersion = "25.11"; 
		  networking.hostName = "dell-3040-1-agh"; 
		}
	  ]; 
    };
  };  
}
