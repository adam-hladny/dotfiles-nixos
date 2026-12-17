{
	inputs.nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.11";
	
	outputs = { nixpkgs, ... }: {
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
			modules = [ ./configuration.nix ];
		};
	};
}
