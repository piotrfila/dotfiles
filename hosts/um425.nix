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
    ../users/kaliko.nix
    ../various/gnupg.nix
    ../various/nix-ld.nix
    ../various/rtl-sdr.nix
    <home-manager/nixos>
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot = {
    binfmt.emulatedSystems = ["aarch64-linux" "riscv64-linux"];
    extraModulePackages = [];
    kernelModules = ["kvm-amd"];
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };
    initrd.availableKernelModules = ["ahci" "nvme" "xhci_pci"];
    initrd.kernelModules = [];
  };

  environment = {
    persistence."/nix/persist" = {
      hideMounts = true;
      directories = [
        "/etc/NetworkManager/system-connections"
        "/etc/mullvad-vpn"
        "/root"
        "/var/log"
        "/var/lib/alsa"
        "/var/lib/bluetooth"
        "/var/lib/nixos"
        "/var/lib/systemd"
      ];
    };
    etc.machine-id.text = "0797e38666bb4669a69854f927d8936f\n";
    systemPackages = [pkgs.ntfs3g];
  };

  fileSystems = {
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
      device = "/dev/disk/by-uuid/9F24-380D";
      fsType = "vfat";
      options = ["uid=0" "gid=0" "umask=0066" "fmask=0077" "dmask=0077" "noatime"];
    };
    "/nix" = {
      device = "/dev/disk/by-uuid/1bf92b6d-6db2-42e8-9b26-6341f09808ef";
      fsType = "ext4";
      neededForBoot = true;
      options = ["noatime"];
    };
    "/mnt/homelab" = {
      device = "192.168.1.3:/vol1";
      fsType = "nfs";
      options = ["x-systemd.automount" "x-systemd.idle-timeout=60" "noauto" "noatime"];
    };
  };

  hardware = {
    bluetooth.enable = true;
    cpu.amd.updateMicrocode = true;
    enableRedistributableFirmware = true;
    i2c.enable = true;
  };

  networking = {
    hostName = "um425";
    networkmanager.enable = true;
  };

  nixpkgs.hostPlatform = "x86_64-linux";

  programs = {
    fuse.userAllowOther = true;
    steam = {
      enable = true;
      # remotePlay.openFirewall = true;
      # dedicatedServer.openFirewall = true;
    };
  };

  services = {
    blueman.enable = true;
    getty.autologinUser = "kaliko";
    mullvad-vpn.enable = true;
    thermald.enable = false;
    udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="backlight", KERNEL=="amdgpu_bl1", MODE="0666", RUN+="${pkgs.coreutils-full}/bin/chmod a+w /sys/class/backlight/%k/brightness"
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="3748", MODE:="0666", SYMLINK+="stlinkv2-1_%n"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="10c4", MODE="0666"
      SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", MODE="0666"
    '';
  };

  system.stateVersion = "23.11";

  systemd = {
    services."set-battery-charging-cap" = {
      description = "set maximum battery charging capacity";
      serviceConfig = {
        ExecStart = "/bin/sh -c \"cat /nix/persist/home/kaliko/.config/batt-cap > /sys/class/power_supply/BATT/charge_control_end_threshold\"";
        Type = "oneshot";
      };
      wantedBy = ["default.target"];
    };

    services."fix-battery-permission" = {
      description = "change permission of charge_control_end_threshold";
      serviceConfig = {
        ExecStart = "/bin/sh -c \"sleep 1; chmod a+w /sys/class/power_supply/BATT/charge_control_end_threshold\"";
        Type = "oneshot";
      };
      wantedBy = ["default.target"];
      wants = ["multi-user.target"];
    };

    network.links = {
      "10-eth0" = {
        linkConfig.Name = "eth0";
        matchConfig.MACAddress = "0c:37:96:1b:27:d3";
      };
      "15-wlan0" = {
        linkConfig.Name = "wlan0";
        matchConfig.MACAddress = "ac:12:03:17:a5:a7";
      };
    };
    network.wait-online.enable = false;
  };

  users.users.kaliko.extraGroups = ["i2c"];

  # virtualisation.docker = {
  #   enable = true;
  #   daemon.settings.data-root = "/nix/persist/docker";
  # };
}
