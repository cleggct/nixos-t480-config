{ config, pkgs, ... }:
{
  # Default boot: Intel UHD 620 drives the desktop; the MX150 uses the open-source
  # nouveau/NVK driver and powers off completely (D3cold) when idle.
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
    ];
  };

  # Extra boot-menu entry "nvidia": NVIDIA's proprietary driver with PRIME offload.
  # The desktop still runs on Intel; run a program on the MX150 with `nvidia-offload <cmd>`.
  # Costs battery: the proprietary driver can't fully power off Pascal GPUs.
  specialisation.nvidia.configuration = {
    system.nixos.tags = [ "nvidia" ];

    services.xserver.videoDrivers = [ "nvidia" ]; # loads the driver (also on Wayland)

    hardware.nvidia = {
      # 580 is the last driver series that supports Pascal (MX150)
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      open = false; # open kernel modules need Turing or newer
      modesetting.enable = true;
      powerManagement.enable = true; # save VRAM across suspend

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true; # provides `nvidia-offload`
        };
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };
}
