{ pkgs, ... }:

{
  imports = [
    ../hardware/baruk.nix
    ../modules/common.nix
    ../modules/stylix.nix
    ../modules/wireless.nix
    ../modules/ilo-link.nix
    ../modules/avahi.nix
    ../modules/deploy-target.nix
  ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    extraConfig = ''
      serial --unit=1 --speed=115200
      terminal_input serial console
      terminal_output serial console
    '';
  };

  boot.kernelParams = [
    "console=tty0"
    "console=ttyS1,115200n8"
  ];

  networking = {
    hostName = "baruk";

    interfaces.eno2.useDHCP = true;
  };

  nix.settings.trusted-users = [
    "matt"
    "root"
    "@wheel"
  ];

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
      gcc
      htop
      iotop
      nmap
      tcpdump
      smartmontools
      pciutils
      usbutils
      ethtool
    ];
  };

  system.stateVersion = "26.11";
}
