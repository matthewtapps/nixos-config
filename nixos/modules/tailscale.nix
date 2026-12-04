{
  config,
  lib,
  pkgs,
  ...
}:

{
  sops.secrets.tailscale-authkey.sopsFile = ../../secrets/tailscale.yaml;

  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client";
    authKeyFile = config.sops.secrets.tailscale-authkey.path;

    extraUpFlags = [
      "--ssh"
      "--operator=matt"
    ];

    extraSetFlags = [ "--operator=matt" ];
  };

  systemd.services.tailscaled.restartIfChanged = false;

  systemd.services.tailscaled-autoconnect.wantedBy = lib.mkForce [ ];

  systemd.services.tailscaled-set.serviceConfig.SuccessExitStatus = "0 1";

  networking.firewall = {
    checkReversePath = "loose";
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };

  environment.systemPackages = with pkgs; [
    tailscale
    ktailctl
  ];
}
