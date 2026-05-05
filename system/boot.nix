{
  programs.limine = {
    enable = true;
    secureBoot = {
      enable = true;
      autoGenerateKeys = true;
      autoEnrollKeys = {
        enable = true;
        extraArgs = [
          "--firmware-builtin"
          "--yes-this-might-brick-my-machine"
        ];
      };
    };
  };

  boot = {
    loader.efi.canTouchEfiVariables = true;
    kernelParams = [
      "quiet"
      "loglevel=3"
    ];
  };

  finit.runlevel = 3;
}
