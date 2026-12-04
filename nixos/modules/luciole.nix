{ ... }:
{
  # Luciole itself comes from the Home Manager module; this is the system side:
  # network shares and Trash over GVfs, drive mounting over udisks2.
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Windows fast startup leaves NTFS dirty, and a dirty volume mounts read-only.
  boot.supportedFilesystems.ntfs = true;

  # udisks2 sets HintSystem on every SATA and NVMe drive, so mounting one asks
  # for an admin password. Waive that for wheel to keep the Windows data drives
  # a single click away.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
           action.id == "org.freedesktop.udisks2.filesystem-unmount-others") &&
          subject.isInGroup("wheel")) {
        return polkit.Result.YES;
      }
    });
  '';
}
