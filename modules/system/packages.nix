{pkgs,...}:
{
 environment.systemPackages = with pkgs; [
    fastfetch
   # bash-completion
   # alacritty
    yazi
    kitty 
   # xwayland-satellite  
    mpv 
    mpvpaper
    zed-editor
   # blender
   # gimp  
    wget
   # qbittorrent
    deluge-gtk
    git
   # xrandr
    curl
    lact 
    noctalia 
    discord
    python3
    cava
    gpu-screen-recorder 
   # sptlrx
   # aider-chat
   # toilet xfce4-xkb-plugin
   # libxkbcommon 
    lutris  wineWow64Packages.stagingFull winetricks
   # vim
    # feh rofi polybar xkb-switch libnotify slock
   ];
}
