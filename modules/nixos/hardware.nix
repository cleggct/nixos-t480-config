{ ... }:
{
  boot.initrd.kernelModules = [ "i915" ];
  # SMBus/RMI4 touchpad mode: real multi-finger tracking (better 3-finger swipes than PS/2)
  boot.kernelParams = [ "psmouse.synaptics_intertouch=1" ];
}
