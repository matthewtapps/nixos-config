{
  device,
  pkgs,
  ...
}:
let
  hyprlandPkg = pkgs.hyprland;
in
{
  home.file."./.config/hypr/bg3.jpg" = {
    source = ./bg3.jpg;
  };

  home.file."./.config/hypr/bg4.jpg" = {
    source = ./bg4.jpg;
  };

  xdg.configFile."hypr/xdph.conf".text = ''
    screencopy:force_shm = 1
  '';

  xdg.configFile."hypr/lua" = {
    source = ./hyprland;
    recursive = true;
  };

  xdg.configFile."xkb/rules/evdev".text = ''
    ! include %S/evdev
    ! option = symbols
      custom:repeatmods = +repeatmods(all)
  '';
  xdg.configFile."xkb/symbols/repeatmods".text = ''
    partial modifier_keys
    xkb_symbols "all" {
        key <LCTL> { repeat = True };
        key <LFSH> { repeat = True };
        key <LALT> { repeat = True };
    };
  '';

  xdg.configFile."hypr/.luarc.json".text = builtins.toJSON {
    workspace.library = [ "${hyprlandPkg}/share/hypr/stubs" ];
    diagnostics.globals = [ "hl" ];
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    portalPackage = null;
    package = null;
    extraConfig = ''
      require("lua.${device}")
      require("lua.common")
    '';
  };

  home.packages = with pkgs; [
    imagemagick
    (writeShellScriptBin "external-monitor-toggle" ''
      ${builtins.readFile ./scripts/external-monitor-toggle.sh}
    '')
  ];
}
