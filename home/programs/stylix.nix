{ pkgs, ... }:
{
  home.pointerCursor.enable = true;

  stylix = {
    enableReleaseChecks = false;
    enable = true;

    base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest-dark-soft.yaml";

    polarity = "dark";

    cursor = {
      package = pkgs.simp1e-cursors;
      name = "Simp1e Cursors";
      size = 22;
    };

    fonts = {
      serif = {
        package = pkgs.geist-font;
        name = "Geist";
      };
      sansSerif = {
        package = pkgs.geist-font;
        name = "Geist";
      };
      monospace = {
        package = pkgs.nerd-fonts.geist-mono;
        name = "GeistMono Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 12;
        terminal = 12;
        desktop = 12;
        popups = 12;
      };
    };

    targets = {
      gtk.enable = true;
      gnome.enable = true;
      hyprland.enable = true;
      kitty.enable = true;
      rofi.enable = false;
      ghostty.enable = true;
      starship.enable = true;
      lazygit.enable = true;
      zen-browser.profileNames = [ "Personal" ];
      qt.enable = true;
      spotify-player.enable = true;
      btop.enable = true;
      noctalia.enable = false;
    };
  };
}
