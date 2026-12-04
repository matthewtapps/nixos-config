{ config, pkgs, ... }:

let
  downloadDir = "%h/Downloads/taildrop";
  queueFile = "\${XDG_RUNTIME_DIR:-/tmp}/taildrop-queue";

  syncd = pkgs.callPackage ../../nixos/packages/taildrop-syncd { };

  taildrop-send = pkgs.writeShellApplication {
    name = "taildrop-send";
    runtimeInputs = [
      config.programs.noctalia.package
      pkgs.coreutils
      pkgs.findutils
      pkgs.gnutar
      pkgs.gzip
      pkgs.wl-clipboard
    ];
    text = ''
      queue="${queueFile}"
      : > "$queue"

      base="''${TMPDIR:-/tmp}"
      find "$base" -maxdepth 1 -name 'taildrop-*' -type d -mtime +1 -exec rm -rf {} + 2>/dev/null || true

      stage=$(mktemp -d -t taildrop-XXXXXX)
      stamp=$(date +%Y%m%d-%H%M%S)

      enqueue() { printf '%s\0' "$1" >> "$queue"; }

      from_clipboard() {
        local types
        types=$(wl-paste --list-types 2>/dev/null || true)
        case "$types" in
          *image/png*)
            wl-paste --type image/png > "$stage/clipboard-$stamp.png"
            enqueue "$stage/clipboard-$stamp.png"
            ;;
          *)
            wl-paste --no-newline > "$stage/clipboard-$stamp.txt" 2>/dev/null || true
            if [ -s "$stage/clipboard-$stamp.txt" ]; then
              enqueue "$stage/clipboard-$stamp.txt"
            fi
            ;;
        esac
      }

      case "''${1:-}" in
        --clipboard)
          from_clipboard
          ;;
        --text)
          shift
          printf '%s' "$*" > "$stage/note-$stamp.txt"
          enqueue "$stage/note-$stamp.txt"
          ;;
        *)
          for path in "$@"; do
            if [ -d "$path" ]; then
              archive="$stage/$(basename "$path")-$stamp.tar.gz"
              tar -czf "$archive" -C "$(dirname "$path")" "$(basename "$path")"
              enqueue "$archive"
            elif [ -e "$path" ]; then
              enqueue "$(realpath "$path")"
            fi
          done
          ;;
      esac

      if [ ! -s "$queue" ]; then
        exit 0
      fi
      noctalia msg panel-open matt/taildrop:panel send
    '';
  };
in
{
  home.packages = [
    taildrop-send
    syncd
  ];

  systemd.user.services.taildrop-syncd = {
    Unit = {
      Description = "Shared text buffer synced across the tailnet";
      After = [ "network.target" ];
    };
    Service = {
      ExecStart = "${syncd}/bin/taildrop-syncd";
      Restart = "always";
      RestartSec = 5;
    };
    Install.WantedBy = [ "default.target" ];
  };

  systemd.user.services.taildrop-receive = {
    Unit = {
      Description = "Receive Taildrop files as they arrive";
      After = [ "network.target" ];
    };
    Service = {
      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${downloadDir}";
      ExecStart = "${pkgs.tailscale}/bin/tailscale file get --loop --verbose --conflict=rename ${downloadDir}";
      Restart = "always";
      RestartSec = 10;
    };
    Install.WantedBy = [ "default.target" ];
  };

  home.file.".local/share/luciole/scripts/Send via Taildrop".source =
    "${taildrop-send}/bin/taildrop-send";
}
