{ ... }:
{
  services.greetd.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    # Lets Noctalia push its theme and wallpaper to the greeter without a
    # polkit password prompt on every change.
    passwordlessSyncUsers = [ "matt" ];
    settings = {
      session.default = "Hyprland (uwsm-managed)";
      user.default = "matt";
    };
  };

  services.gnome.gnome-keyring.enable = true;

  systemd.services.greetd = {
    serviceConfig = {
      Type = "idle";
    };
    unitConfig = {
      After = [ "multi-user.target" ];
    };
  };

  # KDE Connect's firewall range; the daemon itself runs as a user service.
  programs.kdeconnect.enable = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
  };

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    # Matches the package default so cache.nixos.org has the build; the module
    # otherwise overrides to false and forces a local compile.
    withUWSM = true;
  };
}
