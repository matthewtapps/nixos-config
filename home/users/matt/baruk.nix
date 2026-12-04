{ lib, ... }:
{
  imports = [
    ./common.nix
  ];

  stylix.targets.xfce.enable = lib.mkForce false;
}
