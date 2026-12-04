{
  config,
  pkgs,
  host,
  ...
}:

let
  users = builtins.attrNames host.users;
  userConfigs = builtins.listToAttrs (
    map (user: {
      name = user;
      value = {
        isNormalUser = true;
        description = user;
        hashedPasswordFile = config.sops.secrets."${user}-password".path;
        extraGroups = [
          "wheel"
          "networkmanager"
          "video"
        ];
        shell = pkgs.zsh;
        openssh.authorizedKeys.keys = import ./authorized-keys.nix;
      };
    }) users
  );

  passwordSecrets = builtins.listToAttrs (
    map (user: {
      name = "${user}-password";
      value = {
        sopsFile = ../../secrets/users.yaml;
        neededForUsers = true;
      };
    }) users
  );

in
{
  users.users = userConfigs;

  users.mutableUsers = false;

  sops.secrets = passwordSecrets;

  programs.zsh.enable = true;
}
