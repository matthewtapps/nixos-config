{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cachix
  ];

  networking.localCommands = ''
    ip route replace unreachable 192.168.0.0/24 metric 9999
    ip rule del to 192.168.0.0/24 lookup main priority 5200 2>/dev/null || true
    ip rule add to 192.168.0.0/24 lookup main priority 5200
  '';

  nix = {
    settings = {
      substituters = [
        "https://nix-community.cachix.org"
        "https://claude-code.cachix.org"
        "https://noctalia.cachix.org"
        "http://192.168.0.194:5000"
      ];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "claude-code.cachix.org-1:YeXf2aNu7UTX8Vwrze0za1WEDS+4DuI2kVeWEE4fsRk="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "karsa:iL+1/w7TWoG4Xs4uFNTyTyprMtS1T4FAAfxwAr487Og="
      ];

      connect-timeout = 5;
      fallback = true;

      max-jobs = "auto";
      cores = 0;
      system-features = [
        "nixos-test"
        "benchmark"
        "big-parallel"
        "kvm"
      ];

      use-xdg-base-directories = true;
      auto-optimise-store = false;
    };
  };
}
