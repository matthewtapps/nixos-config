{ modulesPath, pkgs, ... }:

{
  imports = [ (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix") ];

  boot.kernelParams = [
    "console=tty0"
    "console=ttyS1,115200n8"
  ];

  boot.initrd.availableKernelModules = [ "hpsa" ];
  boot.kernelModules = [ "hpsa" ];

  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "prohibit-password";
  };

  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPm051kBWmtEh3hM2ajmxTTd6wd/70GdspJMSlfBC5DT matt@Matt-DESKTOP-NIXOS"
  ];

  networking.hostName = "nixos-installer";

  environment.systemPackages = with pkgs; [
    gptfdisk
    parted
    smartmontools
    tmux
    pciutils
    ethtool
    rsync
    git
  ];
}
