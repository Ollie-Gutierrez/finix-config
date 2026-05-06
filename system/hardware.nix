{pkgs, ...}: {
  hardware = {
    firmware = with pkgs; [
      linux-firmware
      sof-firmware
      wireless-regdb
    ];

    graphics = {
      enable = true;
      enable32Bit = true;
    };

    nvidia = {
      enable = true;
      open = true;

      powerManagement = {
        enable = true;
        finegrained = true;
      };

      prime = {
        amdgpuBusId = "PCI:5:0:0";
        nvidiaBusId = "PCI:1:0:0";

        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
    };
  };
}
