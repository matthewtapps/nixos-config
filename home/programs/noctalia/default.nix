{
  config,
  device,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  laptops = [
    "mappo"
  ];
  profile = if builtins.elem device laptops then "laptop" else "desktop";

  processesPython = pkgs.symlinkJoin {
    name = "noctalia-processes-python";
    paths = [ (pkgs.python3.withPackages (ps: with ps; [ psutil pillow pygobject3 ])) ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/python3 --prefix GI_TYPELIB_PATH : ${
        lib.makeSearchPath "lib/girepository-1.0" (
          with pkgs;
          [
            glib.out
            gobject-introspection
            gtk3
            gdk-pixbuf
            pango.out
            harfbuzz
            atk
            cairo
          ]
        )
      }
    '';
  };

  pluginSources = (pkgs.formats.toml { }).generate "30-plugins.toml" {
    plugins.source = [
      {
        name = "official";
        kind = "path";
        location = "${inputs.noctalia-plugins}";
        enabled = true;
      }
      {
        name = "community";
        kind = "path";
        location = "${inputs.noctalia-community-plugins}";
        enabled = true;
      }
    ];
  };

  configDir = pkgs.runCommand "noctalia-config-${device}" { } ''
    install -Dm444 ${./config/base.toml} $out/00-base.toml
    install -Dm444 ${./config/profiles/${profile}.toml} $out/10-${profile}.toml
    install -Dm444 ${./config/devices/${device}.toml} $out/20-${device}.toml
    install -Dm444 ${pluginSources} $out/30-plugins.toml
    ${lib.getExe config.programs.noctalia.package} config validate $out
  '';
in
{
  programs.noctalia = {
    enable = true;
    customPalettes.Everforest = ./palettes/everforest.json;
    extraPackages = with pkgs; [
      bitwarden-cli
      gpu-screen-recorder
      slurp
      kdePackages.kdeconnect-kde
      nix-search-tv
      fzf
      processesPython
    ];
  };

  home.packages = [ pkgs.xdg-utils ];

  xdg.configFile = {
    "noctalia/00-base.toml".source = "${configDir}/00-base.toml";
    "noctalia/10-${profile}.toml".source = "${configDir}/10-${profile}.toml";
    "noctalia/20-${device}.toml".source = "${configDir}/20-${device}.toml";
    "noctalia/30-plugins.toml".source = "${configDir}/30-plugins.toml";

    "noctalia/nixos.svg".source =
      "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
  };

  home.file.".local/share/noctalia/plugins/latency-monitor" = {
    source = ./plugins/latency-monitor;
    recursive = true;
  };

  home.file.".local/share/noctalia/plugins/taildrop" = {
    source = ./plugins/taildrop;
    recursive = true;
  };
}
