{ lib, modulesPath, inputs, ... }: {
  imports = [
    (lib.mkAliasOptionModule [ "hm" ] [ "home-manager" "users" "cylenia" ])
    (modulesPath + "/profiles/qemu-guest.nix")
    (modulesPath + "/installer/scan/not-detected.nix")
    "${inputs.self}/modules/server"
    "${inputs.self}/modules/common"
  ];

  networking = {
    networkmanager.enable = false;
    hostName = "jack";
    useDHCP = false;

    interfaces.ens18 = {
      ipv4.addresses = [ {
        address = "10.0.1.200";
        prefixLength = 16;
      } ];
    };

    defaultGateway = {
      address = "10.0.0.1";
      interface = "ens18";
    };
  };

  boot.initrd.availableKernelModules = [ "ata_piix" "uhci_hcd" "virtio_pci" "virtio_scsi" "sd_mod" "sr_mod" ];
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/96c48353-01d2-4876-8afb-7f7775b74c5d";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/27A3-0799";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };
  
  # don't change this!
  system.stateVersion = "26.05";
  hm.home.stateVersion = "26.05";
}
