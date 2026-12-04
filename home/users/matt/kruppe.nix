_: {
  imports = [
    ./common.nix
    ./common-personal.nix
  ];

  programs.zen-browser.profiles.Personal.settings = {
    "media.av1.enabled" = false;
    "media.mediasource.vp9.enabled" = false;
    "media.hardware-video-decoding.force-enabled" = true;
  };
}
