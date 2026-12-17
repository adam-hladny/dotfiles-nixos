{ lib, ... }:

{
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
  };
  boot.loader.efi.canTouchEfiVariables = true;

  fileSystems = lib.genAttrs [ "/" "/home" "/nix" "/var/log" ] (_: {
    options = [ "compress=zstd" "noatime" ];
  });

  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
}
