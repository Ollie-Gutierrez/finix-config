{config, lib, pkgs, ...}:
let
  pipewire' =
    (pkgs.pipewire.override (
      lib.optionalAttrs config.services.mdevd.enable {
        enableSystemd = false;
        udev = pkgs.libudev-zero;
      }
    )).overrideAttrs
      (o: {
        patches = o.patches or [ ] ++ lib.optionals config.services.mdevd.enable [
          ../patches/pipewire.patch
        ];
      });

  wireplumber' = pkgs.wireplumber.override (
    lib.optionalAttrs config.services.mdevd.enable {
      pipewire = pipewire';
    }
  );
in {
  environment.systemPackages = [
    pipewire'
    wireplumber'
  ];
}
