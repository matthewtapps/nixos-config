{ ... }:
{
  programs.luciole.enable = true;

  # icefish/phone-connect drives kdeconnectd over D-Bus.
  services.kdeconnect.enable = true;
}
