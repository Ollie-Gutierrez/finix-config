{
	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

		#finix.url = "github:Ollie-Gutierrez/finix/feat/limine-secure-boot";
		finix.url = "git+file:/etc/nixos/finix-patched";

		hjem = {
			url = "github:r0chd/hjem";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		neunix = {
			url = "github:ricardomaps/neu-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = inputs:
		let
			lib = import ./lib inputs;
		in
		{
			nixosConfigurations = lib.mkHosts ./hosts;
		};
}
