{ pkgs, lib, ... }:
{
  services = {
    printing.enable = true;
    geoclue2.enable = true;
  };

  environment = {
    variables = {
      EDITOR = "nvim";
    };
    systemPackages = with pkgs; [
      ghostty.terminfo
      neovim
      wget
      git
      gh
      chezmoi
      curl
      lazygit
      lazydocker
      bash
      ssh-to-age
      sops
      wol
      nh
      nix-output-monitor
      nix-tree
      nix-diff
      nix-du
    ];
  };

  systemd.user.services.dbus-broker.restartIfChanged = false;
  systemd.user.services.dbus-broker.reloadIfChanged = lib.mkForce false;

  services.envfs.enable = true;

  imports = [
    ./ssh.nix
    ./fonts.nix
    ./locale.nix
    ./nix-options.nix
    ./linux-kernel.nix
    ./cachix.nix
    ./tailscale.nix
  ];
}
