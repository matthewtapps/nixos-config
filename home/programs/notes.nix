{ config, pkgs, ... }:

let
  notesDir = "${config.home.homeDirectory}/notes";
  notes-clone = pkgs.writeShellApplication {
    name = "notes-clone";
    runtimeInputs = [
      pkgs.git
      pkgs.git-crypt
      pkgs.openssh
    ];
    text = ''
      export GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new"
      git clone git@github.com:matthewtapps/notes.git ${notesDir}
      cd ${notesDir}
      git-crypt unlock /run/secrets/notes-git-crypt-key
    '';
  };
in
{
  home.packages = [ pkgs.git-crypt ];

  systemd.user.services.notes-clone = {
    Unit = {
      Description = "Clone and unlock the notes vault";
      After = [ "network-online.target" ];
      ConditionPathExists = "!${notesDir}/.git";
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${notes-clone}/bin/notes-clone";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
