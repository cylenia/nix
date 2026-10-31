{ lib, pkgs, config, modulesPath, inputs, ... }: {
  imports = [
    (lib.mkAliasOptionModule [ "hm" ] [ "home-manager" "users" "cylenia" ])
    (modulesPath + "/installer/scan/not-detected.nix")
    "${inputs.self}/modules/desktop"
    "${inputs.self}/modules/common"
  ];

  networking.hostName = "jane";
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.bluetooth.enable = true;

  boot.initrd.availableKernelModules = [ "xhci_pci" "thunderbolt" "nvme" "usb_storage" "sd_mod" ];
  boot.kernelModules = [ "kvm-intel" ];
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
      intel-compute-runtime
    ];
  };
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];
  hardware.nvidia.open = true;
  hardware.nvidia.prime = {
    offload = {
      enable = true;
      enableOffloadCmd = true;
    };
    
    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";
  };
  
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/b28c877d-d6e7-4662-b622-9c2a0b1c7da6";
    fsType = "btrfs";
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/b28c877d-d6e7-4662-b622-9c2a0b1c7da6";
    fsType = "btrfs";
    neededForBoot = true;
    options = [ "subvol=home" ];
  };
  
  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/b28c877d-d6e7-4662-b622-9c2a0b1c7da6";
    fsType = "btrfs";
    options = [ "subvol=nix" ];
  };
  
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/E671-27BA";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };
  
  swapDevices = [{ device = "/dev/disk/by-uuid/aae3e9ff-5a6b-4499-a6b7-56a59e2645e5"; }];

  # don't change this!
  system.stateVersion = "25.11";
  hm.home.stateVersion = "26.05";
}



