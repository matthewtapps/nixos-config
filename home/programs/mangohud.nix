{ pkgs, ... }:

{
  xdg.configFile."MangoHud/MangoHud.conf".text = ''
    gpu_stats
    gpu_temp
    gpu_power
    gpu_load_change
    cpu_stats
    cpu_temp
    cpu_power
    cpu_load_change

    fps
    frametime
    frame_timing=1

    position=top-left
    font_size=16
    background_alpha=0.4
    round_corners=8

    toggle_hud=Shift_L+F12

  '';

  home.packages = with pkgs; [
    goverlay
    mangohud
  ];
}
