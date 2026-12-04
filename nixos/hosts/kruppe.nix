{ lib, pkgs, ... }:

{
  imports = [
    ../hardware/kruppe.nix
    ../modules/common.nix
    ../modules/desktop.nix
    ../modules/stylix.nix
    ../modules/wayland.nix
    ../modules/audio.nix
    ../modules/luciole.nix
    ../modules/networkmanager.nix
    ../modules/home-server/dns.nix
    ../modules/home-server/homeassistant.nix
    ../modules/home-server/quartermaster.nix
    ../modules/home-server/reverse-proxy.nix
    ../modules/home-server/fail2ban.nix
    ../modules/avahi.nix
    ../modules/deploy-target.nix
  ];

  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub = {
      enable = true;
      devices = [ "nodev" ];
      efiSupport = true;
      useOSProber = true;
    };
  };

  networking = {
    hostName = "kruppe";
  };

  services.tailscale = {
    useRoutingFeatures = lib.mkForce "both";
    extraUpFlags = [ "--advertise-exit-node" ];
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
      bun
      gcc
      htop
      iotop
      nmap
      tcpdump
    ];
  };

  hardware = {
    bluetooth.enable = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
      ];
    };
  };

  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", TEST=="power/control", ATTR{power/control}="on"
  '';

  system.stateVersion = "24.05";
}
