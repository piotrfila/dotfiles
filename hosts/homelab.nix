{
  config,
  lib,
  modulesPath,
  pkgs,
  ...
}: let
  util = import ../util.nix {};
in {
  imports = [
    "${util.impermanence}/nixos.nix"
    ./common.nix
    ../gui
    ../network/systemd-eth0.nix
    ../users/kaliko.nix
    ../various/gnupg.nix
    ../various/nix-ld.nix
    <home-manager/nixos>
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot = {
    binfmt.emulatedSystems = ["aarch64-linux" "riscv64-linux"];
    extraModulePackages = [];
    kernelModules = ["kvm-intel"];
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };
    initrd.availableKernelModules = ["ahci" "nvme" "xhci_pci"];
    initrd.kernelModules = [];
  };

  environment = {
    etc.machine-id.text = "a6b226f9843b43d5986bf217c96009d0\n";
    systemPackages = [pkgs.ntfs3g];
  };

  fileSystems =
    {
      "/" = {
        device = "tmpfs";
        fsType = "tmpfs";
        neededForBoot = true;
        options = ["size=4G" "mode=755"];
      };
      "/home/kaliko" = {
        device = "tmpfs";
        fsType = "tmpfs";
        neededForBoot = true;
        options = ["size=32G" "mode=777"];
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/4444-3E58";
        fsType = "vfat";
        options = ["uid=0" "gid=0" "umask=0066" "fmask=0077" "dmask=0077" "noatime"];
      };
      "/nix" = {
        device = "/dev/disk/by-uuid/6c5dd40d-7e9a-4402-b14b-2cad05e39385";
        fsType = "ext4";
        neededForBoot = true;
        options = ["noatime"];
      };
    }
    // builtins.listToAttrs (
      map (x: {
        name = x;
        value = {
          depends = ["/nix"];
          device = "/nix/persist" + x;
          fsType = "none";
          options = ["bind"];
        };
      }) [
        "/etc/mullvad-vpn"
        "/root"
        "/var/log"
        "/var/lib/alsa"
        "/var/lib/libvirt"
        "/var/lib/nfs"
        "/var/lib/nixos"
        "/var/lib/systemd"
      ]
    );

  hardware = {
    cpu.intel.updateMicrocode = true;
    enableRedistributableFirmware = true;
    graphics.enable = true;
    nvidia = {
      modesetting.enable = true;
      nvidiaSettings = true;
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
    };
  };

  networking = {
    hostName = "homelab";
    useNetworkd = true;
  };

  nixpkgs.hostPlatform = "x86_64-linux";

  programs = {
    fuse.userAllowOther = true;
    # steam = {
    #   enable = true;
    # remotePlay.openFirewall = true;
    # dedicatedServer.openFirewall = true;
    # };
  };

  services = {
    getty.autologinUser = "kaliko";
    mullvad-vpn.enable = true;
    nfs.server = {
      enable = true;
      exports = ''
        /export        192.168.1.2(rw,fsid=0,no_subtree_check)
        /export/vol1   192.168.1.2(rw,nohide,insecure,no_subtree_check)
      '';
    };
    # ollama = {
    #   enable = true;
    #   package = pkgs.ollama-cuda;
    # };
    # open-webui = {
    #   enable = true;
    #   environment = {
    #     "ANONYMIZED_TELEMETRY" = "False";
    #     "DO_NOT_TRACK" = "True";
    #     "SCARF_NO_ANALYTICS" = "True";
    #     "TZ" = "Europe/Warsaw";
    #     "OLLAMA_API_BASE_URL" = "http://127.0.0.1:11434/api";
    #     "OLLAMA_BASE_URL" = "http://127.0.0.1:11434";
    #     "WEBUI_AUTH" = "False";
    #   };
    # };
    xserver.videoDrivers = ["nvidia"];
  };

  # specialisation = {
  #   vfio-passthrough.configuration = let
  #     vfioIDs = [
  #       "10de:13c2" # GTX 970 Graphics
  #       "10de:0fbb" # GTX 970 Audio
  #       "10de:1b80" # GTX 1080 Graphics
  #       "10de:10f0" # GTX 1080 Audio
  #       "10de:2203" # RTX 4060 Ti Graphics
  #       "10de:28bd" # RTX 4060 Ti Audio
  #       "1b21:1242" # Secondary USB controller
  #     ];
  #   in {
  #     system.nixos.tags = ["vfio-passthrough"];
  #     imports = [../various/passthrough.nix];
  #     boot.kernelParams = [
  #       "intel_iommu=on"
  #       ("vfio-pci.ids=" + lib.concatStringsSep "," vfioIDs)
  #     ];
  #   };
  # };

  system.stateVersion = "23.11";

  systemd.network.links."10-eth0" = {
    matchConfig.MACAddress = "d8:cb:8a:9b:96:6a";
    linkConfig.Name = "eth0";
  };

  users.users.kaliko.extraGroups = ["i2c" "libvirtd"];
}
