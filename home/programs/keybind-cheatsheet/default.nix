{ pkgs, lib, ... }:
let
  cheatsheet = pkgs.writeShellScriptBin "keybind-cheatsheet" ''
    set -euo pipefail
    export PATH=${lib.makeBinPath (with pkgs; [ jq less gnugrep gawk gnused coreutils util-linux ])}:$PATH

    RULE='────────────────────────────────────────────────────────────────'

    section() {
      local title="$1" body="$2"
      [ -n "$body" ] || return 0
      printf '\n  \033[1m%s\033[0m\n  %s\n' "$title" "$RULE"
      printf '%s\n' "$body" | column -t -s "$(printf '\t')" | sed 's/^/  /'
    }

    hypr_rows() {
      hyprctl binds -j 2>/dev/null | jq -r '
        def mods($m): [
          {b:64, n:"SUPER"}, {b:4, n:"CTRL"},
          {b:8,  n:"ALT"},   {b:1, n:"SHIFT"}
        ] | map(select($m / .b | floor % 2 == 1) | .n) | join(" + ");

        .[]
        | select(.description != "" and .description != null)
        | (if mods(.modmask) == "" then .key else mods(.modmask) + " + " + .key end) as $lhs
        | (.description | ascii_downcase) as $d
        | (if   $d | test("volume|mute|track|play|brightness|display")  then "media"
           elif $d | test("workspace|scratchpad|monitor")               then "workspace"
           elif $d | test("focus|window|float|fullscreen|pseudo|tile")  then "window"
           else "action" end) as $cat
        | [$cat, $lhs, .description] | @tsv
      '
    }

    section_cat() {
      section "$1" "$(printf '%s\n' "$2" | awk -F'\t' -v c="$3" '$1 == c { print $2 "\t" $3 }')"
    }

    render() {
      printf '  \033[1mKEYBINDS\033[0m   Herdr home-row: hold  f (left) or j (right), then key (opposite hand). Add Shift for the shift-family; either press order works.\n'

      section "HERDR · PANES  (hold f/j + key)" "$(printf '%b\n' \
        'h  j  k  l\tfocus pane  left / down / up / right' \
        'v  /  s\tsplit  vertical (right) / horizontal (below)' \
        'x\tclose pane' \
        'z\tzoom pane' \
        'r\tresize mode' \
        'e\tedit scrollback' \
        'y\tcopy / scrollback mode')"

      section "HERDR · TABS  (hold f/j + key)" "$(printf '%b\n' \
        'c\tnew tab' \
        'n  /  p\tnext / previous tab' \
        'd\tclose tab')"

      section "HERDR · SESSION  (hold f/j + key)" "$(printf '%b\n' \
        'q\tdetach client' \
        'w\tworkspace picker' \
        '[  /  ]\tprevious / next workspace' \
        'g\tgoto' \
        'o\topen notification target' \
        'b\ttoggle sidebar' \
        'hold + / (or ?)\tthis cheatsheet')"

      section "HERDR · SHIFT-FAMILY  (hold f/j + Shift, then key)" "$(printf '%b\n' \
        'Shift + h/j/k/l\tswap pane in direction' \
        'Shift + p\trename pane' \
        'Shift + t\trename tab' \
        'Shift + x\tclose tab' \
        'Shift + n\tnew workspace' \
        'Shift + w\trename workspace' \
        'Shift + d\tclose workspace' \
        'Shift + g\tnew worktree (from base)' \
        'Shift + o\topen worktree picker' \
        'Shift + b\tremove worktree checkout' \
        'Shift + r\treload config' \
        'Shift + s\tsettings' \
        'Shift + / (?)\tthis cheatsheet')"

      section "HERDR · TYPING THESE BY HAND" "$(printf '%b\n' \
        'Ctrl+b then <key>\tworks for the plain family above' \
        'Ctrl+alt+<key>\tworks for the shift family above (no prefix)' \
        'Ctrl+b then Shift+<key>\tDOES NOT WORK -- shift exits prefix mode' \
        'Ctrl+b then Tab\tcycle pane next (no home-row equivalent)')"

      local rows; rows="$(hypr_rows || true)"
      section_cat "HYPRLAND · WINDOWS & FOCUS" "$rows" window
      section_cat "HYPRLAND · WORKSPACES"      "$rows" workspace
      section_cat "HYPRLAND · MEDIA & HARDWARE" "$rows" media
      section_cat "HYPRLAND · LAUNCH & ACTIONS" "$rows" action

      printf '\n  Press q or Esc to close.\n'
    }

    case "''${1:-view}" in
      view)
        render | less -R
        ;;
      toggle)
        addr=$(hyprctl clients -j | jq -r 'first(.[] | select(.class == "cheatsheet") | .address) // empty')
        if [ -n "$addr" ]; then
          hyprctl dispatch closewindow "address:$addr"
        else
          ghostty --class=cheatsheet -e keybind-cheatsheet view &
        fi
        ;;
      *)
        echo "usage: keybind-cheatsheet [view|toggle]" >&2
        exit 2
        ;;
    esac
  '';
in
{
  home.packages = [ cheatsheet ];
}
