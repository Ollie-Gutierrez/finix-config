{
	arch = "x86_64";
	username = "aecyr";

	config = { pkgs, ... }: {
		boot = {
			kernelPackages = pkgs.linuxKernel.packages.linux_xanmod_latest;

			initrd.availableKernelModules = [
				"nvme"
				"xhci_pci"
				"usbhid"
			];
		};

		swapDevices = [
			{device = "/dev/mapper/pool-swap";}
		];

		fileSystems = {
			"/tmp" = {
				fsType = "tmpfs";
				options = [
					"rw"
					"nosuid"
					"nodev"
					"mode=1777"
					"X-mount.mkdir"
				];
			};

			"/" = {
				fsType = "tmpfs";
				options = [
					"defaults"
					"size=2G"
					"mode=755"
					"nosuid"
					"nodev"
				];
			};

			"/boot" = {
				fsType = "vfat";
				device = "/dev/nvme0n1p1";
				options = [
					"defaults"
					"umask=0077"
					"X-mount.mkdir"
				];
			};

			"crypted" = {
				fsType = "luks";
				device = "/dev/nvme0n1p2";
				neededForBoot = true;
				options = [
				  "--allow-discards"
				 ];
			};

			"lvm_vg" = {
				fsType = "lvm";
				neededForBoot = true;
				device = "/dev/mapper/crypted";
			};

			"/nix" = {
				fsType = "btrfs";
				device = "/dev/mapper/pool-btrfs";
				options = [
					"defaults"
					"noatime"
					"subvol=/@nix"
					"compress-force=zstd"
				];
			};

			"/persist" = {
				fsType = "btrfs";
				device = "/dev/mapper/pool-btrfs";
				neededForBoot = true;
				options = [
					"defaults"
					"noatime"
					"subvol=/@persist"
					"compress-force=zstd"
				];
			};
		};
	};
}
