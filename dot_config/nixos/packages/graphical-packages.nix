{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # Applications
    audacity
    darktable
    discord
    ente-desktop
    firefox
    godot-mono
    hydrus
    ivpn-ui
    krita
    libreoffice-qt6
    nheko
    pavucontrol
    protonmail-desktop
    proton-drive-cli
    qbittorrent
    rawtherapee
    shotcut
    signal-desktop
    spotify
    vesktop
    vlc
    wezterm
    zoom-us

    # Game Stuff
    prismlauncher

    # KDE specific
    kdePackages.dolphin
    kdePackages.dolphin-plugins
    kdePackages.filelight
    kdePackages.isoimagewriter
    kdePackages.kclock
    kdePackages.kdeconnect-kde
    kdePackages.kdegraphics-thumbnailers
    kdePackages.kdenlive
    kdePackages.kimageformats
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.krdp
    kdePackages.kwallet-pam
    kdePackages.partitionmanager
    qdirstat

    # Other graphical tools
    gtk3
    libnotify
    todoist-electron
    wmctrl
    xclip
  ];
}
