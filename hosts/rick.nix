{ lib, config, modulesPath, inputs, ... }: {
  imports = [
    (lib.mkAliasOptionModule [ "hm" ] [ "home-manager" "users" "cylenia" ])
    (modulesPath + "/installer/scan/not-detected.nix")
    "${inputs.self}/modules/desktop"
    "${inputs.self}/modules/common"
  ];

  networking.hostName = "rick";
  hardware.bluetooth.enable = true;

  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usbhid" "usb_storage" "sd_mod" ];
  boot.kernelModules = [ "kvm-amd" ];
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  programs.solaar = {
    enable = true;
    userService.enable = true;
  };

  nixpkgs.config.rocmSupport = true;
  hardware.amdgpu.opencl.enable = true;
  hardware.graphics = {
    enable = true;
  };
  
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/95f7cba4-2016-4f6f-a886-e54ef48b4d0e";
    fsType = "btrfs";
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/95f7cba4-2016-4f6f-a886-e54ef48b4d0e";
    fsType = "btrfs";
    neededForBoot = true;
    options = [ "subvol=home" ];
  };
  
  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/95f7cba4-2016-4f6f-a886-e54ef48b4d0e";
    fsType = "btrfs";
    options = [ "subvol=nix" ];
  };
  
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/67EB-E4FA";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };
  
  swapDevices = [{ device = "/dev/disk/by-uuid/ec1f8292-83dc-4add-802e-70afa5998026"; }];

  # don't change this!
  system.stateVersion = "26.05";
  hm.home.stateVersion = "26.05";
}
