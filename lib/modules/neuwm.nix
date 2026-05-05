{
	config,
	pkgs,
	lib,
	...
}:
let
	cfg = config.programs.neuwm;

	libinput = pkgs.libinput.override (
		lib.optionalAttrs config.services.mdevd.enable {
			udev = pkgs.libudev-zero;
			wacomSupport = false;
		}
	);

	neuswc = pkgs.neuswc.override {
		inherit libinput;
		udev = pkgs.libudev-zero;
	};

	neuwm = pkgs.neuwm.override {
		inherit libinput neuswc;
		udev = pkgs.libudev-zero;
	};
in
{
	options.programs.neuwm = {
		enable = lib.mkOption {
			type = lib.types.bool;
			default = false;
			description = ''
				Whether to enable neuwm.
			'';
		};

		package = lib.mkOption {
			type = lib.types.package;
			default = neuwm;
			defaultText = lib.literalExpression "pkgs.neuwm";
			description = ''
				The package to use for `neuwm`.
			'';
		};
	};

	config = lib.mkIf cfg.enable {
		environment = {
			systemPackages = [ cfg.package ];
		};

		security.wrappers.swc-launch = {
			source = "${neuswc}/bin/swc-launch";
			owner = "root";
			group = "root";
			setuid = true;
		};
	};
}
