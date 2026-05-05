inputs:
let
	nixpkgs = inputs.nixpkgs;
	finix = inputs.finix;
	theme = import ../theme.nix;
in
nixpkgs.lib.extend (final: prev: {
	mkHost = hostsDir: file:
		let
			hostname = prev.removeSuffix ".nix" (baseNameOf file);
			hostConfig = import file;
			pkgs = import nixpkgs {
				system = "${hostConfig.arch}-linux";
				config.allowUnfree = true;

				overlays = [
					inputs.neunix.overlays.default
				];
			};
		in
			finix.lib.finixSystem {
				inherit (pkgs) lib;

				specialArgs = {
					inherit inputs hostname theme;
					inherit (hostConfig) username;
				};
				modules = [
					{nixpkgs.pkgs = pkgs;}
					{networking.hostName = hostname;}
					(if hostConfig ? config then hostConfig.config else {})

					inputs.hjem.finixModules.default
				]
				++ final.importDir ./modules
				++ final.importDir ../system
				++ final.importDir ../home
				++ builtins.attrValues finix.nixosModules;
			};

	importDir = dir:
		let
			files = prev.filesystem.listFilesRecursive dir;
			nixFiles = prev.filter (f: prev.hasSuffix ".nix" (toString f)) files;
		in
			map import nixFiles;

	mkHosts = hostsDir:
		let
			files = prev.filesystem.listFilesRecursive hostsDir;
			nixFiles = prev.filter (f: prev.hasSuffix ".nix" (toString f)) files;
			toName = file: prev.removeSuffix ".nix" (baseNameOf file);
		in
			prev.listToAttrs (map (file: {
				name = toName file;
				value = final.mkHost hostsDir file;
			}) nixFiles);
})
