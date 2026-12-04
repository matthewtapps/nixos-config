{ config, pkgs, ... }:
{
  services.ollama = {
    enable = true;
    host = "0.0.0.0";
    port = 11434;
  };

  networking.firewall.allowedTCPPorts = [ 11434 ];
}
