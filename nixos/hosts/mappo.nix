{ inputs, pkgs, ... }:

{
  imports = [
    ../hardware/mappo.nix
    ../modules/common.nix
    ../modules/wayland.nix
    ../modules/stylix.nix
    ../modules/virtualization.nix
    ../modules/audio.nix
    ../modules/luciole.nix
    ../modules/networkmanager.nix
    ../modules/steam.nix
    ../modules/avahi.nix
    ../modules/laptop.nix
    ../modules/deploy-target.nix
  ];

  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub.enable = true;
    grub.device = "nodev";
    grub.efiSupport = true;
    grub.memtest86.enable = true;
  };

  networking = {
    hostName = "mappo";
    firewall.enable = false;
  };

  nix.settings.trusted-users = [
    "matt"
    "root"
    "@wheel"
  ];

  networking.hosts = {
    "127.0.0.1" = [
      "rosterfy2.localhost.com"
      "sub.rosterfy2.localhost.com"
      "localstack"
      "gcloud-emulator"
    ];
  };

  programs = {
    zsh = {
      enable = true;
      enableCompletion = false;
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [ stdenv.cc.cc ];
    };

  };

  environment = {
    systemPackages = with pkgs; [
      openssl
      bun
      gcc
      inputs.deploy-rs.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };

  hardware = {
    bluetooth.enable = true;
  };

  boot.kernelParams = [
    "amd_pstate=active"
    "acpi_backlight=native"
    "resume_offset=194351104"
  ];

  boot.resumeDevice = "/dev/disk/by-uuid/e5e7e0a0-46af-4a36-9c2a-936bcf0f0660";

  boot.blacklistedKernelModules = [ "nxp-nci" "nxp-nci-i2c" ];
  hardware.sensor.iio.enable = false;

  swapDevices = [
    {
      device = "/swapfile";
      size = 16 * 1024;
    }
  ];

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  system.stateVersion = "24.05";
}
