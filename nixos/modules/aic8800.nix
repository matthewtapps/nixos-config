{ pkgs, config, ... }:

{
  boot.extraModulePackages = [
    (config.boot.kernelPackages.callPackage ../packages/aic8800.nix { })
  ];

  hardware.firmware = [
    (pkgs.callPackage ../packages/aic8800-firmware.nix { })
  ];

  environment.systemPackages = [ pkgs.usb-modeswitch ];
  services.udev.extraRules = ''
    ATTR{idVendor}=="a69c", ATTR{idProduct}=="5724", RUN+="${pkgs.usb-modeswitch}/bin/usb_modeswitch -KQ -v a69c -p 5724"
  '';
}
