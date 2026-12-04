{ pkgs, ... }: {
  powerManagement.enable = true;
  powerManagement.powertop.enable = true;

  services.auto-cpufreq = {
    enable = true;
    settings = {
      battery = {
        governor = "powersave";
        turbo = "auto";
        energy_performance_preference = "power";
      };
      charger = {
        governor = "powersave";
        turbo = "auto";
        energy_performance_preference = "balance_performance";
      };
    };
  };

  services.upower = {
    enable = true;
    ignoreLid = true;
  };

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  systemd.services.disable-lid-wakeup = {
    description = "Disarm the ACPI lid wakeup source";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = pkgs.writeShellScript "disable-lid-wakeup" ''
        if grep -q '^LID.*enabled' /proc/acpi/wakeup; then
          echo LID > /proc/acpi/wakeup
        fi
      '';
    };
  };

  services.devmon.enable = true;
  services.udisks2.enable = true;

  hardware.rasdaemon.enable = true;

  services.fwupd.enable = true;

  services.fprintd.enable = true;
  security.pam.services.login.fprintAuth = false;
  security.pam.services.greetd.fprintAuth = true;
  security.pam.services.sudo.fprintAuth = true;

  environment.systemPackages = with pkgs; [ powertop ];
}
