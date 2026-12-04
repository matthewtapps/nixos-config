{
  pkgs,
  inputs,
  ...
}:
let
  herdr = inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default;

  mkConfig = worktreeDir: ''
    onboarding = false

    [update]
    version_check = false

    [theme]
    name = "terminal"

    [theme.custom]
    accent      = "#a7c080"  # highlight background
    surface_dim = "#232a2e"  # accent-highlight text + active-row bg + dividers
    surface0    = "#2d353b"  # selected-row bg
    surface1    = "#4d5960"  # dragged-row / secondary bg
    mauve       = "#d699b6"  # branch label on highlighted rows

    [ui]
    agent_panel_sort = "priority"

    pane_scrollbars = false

    [worktrees]
    directory = "${worktreeDir}"

    [keys]
    prefix = "ctrl+b"

    split_horizontal = ["prefix+minus", "prefix+s"]
    copy_mode        = "prefix+y"                     # y (yank)

    previous_workspace = "prefix+["
    next_workspace     = "prefix+]"

    swap_pane_left   = "ctrl+alt+h"
    swap_pane_down   = "ctrl+alt+j"
    swap_pane_up     = "ctrl+alt+k"
    swap_pane_right  = "ctrl+alt+l"
    rename_pane      = "ctrl+alt+p"
    rename_tab       = "ctrl+alt+t"
    close_tab        = ["ctrl+alt+x", "prefix+d"]
    new_workspace    = "ctrl+alt+n"
    rename_workspace = "ctrl+alt+w"
    close_workspace  = "ctrl+alt+d"
    new_worktree     = "ctrl+alt+g"
    open_worktree    = "ctrl+alt+o"
    remove_worktree  = "ctrl+alt+b"
    reload_config    = "ctrl+alt+r"
    settings         = "ctrl+alt+s"
  '';
in
{
  home.packages = [ herdr ];

  xdg.configFile."herdr/config.toml".text = mkConfig "~/.herdr";
  xdg.configFile."herdr/config-cs.toml".text = mkConfig "~/cs";
  xdg.configFile."herdr/config-dev.toml".text = mkConfig "~/dev";
}
