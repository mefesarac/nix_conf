{
	description = "nixos configuration"; 
	
	inputs = {
	   nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	   zen-browser.url = "github:0xc000022070/zen-browser-flake";

	   # Doom Emacs documentation sources (see doom-docs.nix)
	   x86-manpages = { url = "github:ttmo-O/x86-manpages"; flake = false; };
	   riscv-unified-db = { url = "github:riscv/riscv-unified-db"; flake = false; };
	   doom-config = { url = "github:mefesarac/doom-config-mefesarac"; flake = false; };
	};

    	outputs = { self, nixpkgs, zen-browser, x86-manpages, riscv-unified-db, doom-config, ... }:
	    {
	    	nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			specialArgs = { inherit zen-browser x86-manpages riscv-unified-db doom-config; };
			modules = [
				./configuration.nix
				./doom-docs.nix
			];
	      	};
	    };


}
