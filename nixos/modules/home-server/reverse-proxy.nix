{ inputs, pkgs, ... }:
{
  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;
    recommendedOptimisation = true;
    recommendedGzipSettings = true;

    virtualHosts = {
      "mattys.cloud" = {
        forceSSL = true;
        enableACME = true;

        locations."/" = {
          proxyPass = "http://127.0.0.1:8123";
          proxyWebsockets = true;
        };
      };

      "foundry.mattys.cloud" = {
        forceSSL = true;
        enableACME = true;
        locations."/" = {
          proxyPass = "http://127.0.0.1:30000";
          proxyWebsockets = true;
          extraConfig = ''
            proxy_ssl_server_name on;
            proxy_pass_header Authorization;
            client_max_body_size 300M;
          '';
        };
      };

      "llm.mattys.cloud" = {
        forceSSL = true;
        enableACME = true;
        locations."/" = {
          proxyPass = "http://127.0.0.1:8080";
          proxyWebsockets = true;
        };
      };

      "ac.mattys.cloud" = {
        forceSSL = true;
        enableACME = true;
        locations."/" = {
          proxyPass = "http://192.168.0.206";
          extraConfig = ''
            allow 192.168.0.0/24;
            allow 100.64.0.0/10;
            allow 87.121.93.120;
            deny all;
          '';
        };
      };

      "sheets.mattys.cloud" = {
        forceSSL = true;
        enableACME = true;
        root = "/var/lib/gcs-sheets";
      };

      "quartermaster.mattys.cloud" = {
        forceSSL = true;
        enableACME = true;
        root = inputs.lsag-quartermaster.packages.${pkgs.stdenv.hostPlatform.system}.pages;

        extraConfig = ''
          add_header x-robots-tag "noindex, nofollow" always;
        '';

        locations."/" = {
          tryFiles = "$uri $uri/ /index.html";
        };

        locations."/api/" = {
          proxyPass = "http://127.0.0.1:8081";
        };
      };
    };
  };

  systemd.tmpfiles.rules = [ "d /var/lib/gcs-sheets 0755 matt users -" ];

  security.acme = {
    acceptTerms = true;
    defaults.email = "me@mattys.cloud";
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      80
      443
    ];
    logRefusedConnections = true;
    logRefusedPackets = false;
  };

  users.users.nginx.extraGroups = [ "acme" ];
}
