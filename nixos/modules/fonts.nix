{ pkgs, ... }:

{
  fonts.fontDir.enable = true;

  fonts.enableDefaultPackages = true;

  fonts.packages = with pkgs; [
    noto-fonts
    font-awesome
    geist-font
    nerd-fonts.geist-mono

    corefonts
    vista-fonts

    caladea
    carlito
  ];
}
