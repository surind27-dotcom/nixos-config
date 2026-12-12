# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules/system/disks.nix
      ./modules/system/packages.nix
      ./modules/system/aliases.nix
      ./modules/system/mimeapps_packages.nix
      
    ];
#flakes enable
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "nodev";
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.useOSProber = true;
  boot.supportedFilesystems = ["ntfs3"];

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  boot.kernelModules = [ "xt_NFQUEUE" ];
  networking.firewall.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Moscow";
  time.hardwareClockInLocalTime = true;

  # Select internationalisation properties.
  i18n = {
  defaultLocale = "ru_RU.UTF-8";
  supportedLocales = [
    "ru_RU.UTF-8/UTF-8"
    "en_US.UTF-8/UTF-8"
  ];
};

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Enable the Gnome Desktop Environment.
  services.displayManager.gdm.enable = false;
  services.desktopManager.gnome.enable = false;
  #Ly greeter
  services.displayManager.ly.enable = false;
  #Noctalia greeter
  services.displayManager.noctalia-greeter = {
  enable = true;
  settings = {
    cursor.size = 24;
    keyboard.layout = "us";
  };
  cursorTheme = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
  };
};
  #niri
  programs.niri.enable = false;
  #x11 (xfce)
  services.xserver.enable = false;
  services.xserver.desktopManager.xfce.enable = false;
  services.xserver.desktopManager.xterm.enable = false;
  services.xserver.xkb = {
    layout = "us,ru";
    variant = "";
    options = "grp:win_space_toggle";
  };
  
  # Enable CUPS to print documents.
  services.printing.enable = false;


  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };
  hardware.alsa.enablePersistence = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."danil" = {
    isNormalUser = true;
    description = "danil";
    extraGroups = [ "networkmanager" "wheel" "wireshark"];
    packages = with pkgs; [
    #  thunderbird
    ];
  };
#programs
programs.starship.enable = true;
  programs.firefox.enable = true;
  programs.steam = {
   enable = true;
   extest.enable = true; 
};
  programs.xwayland.enable = true;
 programs.wireshark = {
  enable = false;
  package = pkgs.wireshark;
 };
  #programs.throne.enable = true;
  #programs.throne.tunMode.enable = true;
programs.nix-ld = {
  enable = true;
  libraries = with pkgs; [
    libx11
    libxext
    libxcursor
    libxrandr  
    libxxf86vm
    libxi
    libxrender
    libxtst
    libxcomposite
    libxdamage
    libxfixes
    libxinerama
    libxscrnsaver
    libsm
    libice
    libxcb 

    alsa-lib
    libpulseaudio
    libGL
    openssl
    zlib
    stdenv.cc.cc.lib
  ];
};
  #Sunshine
  services.sunshine = {
  enable = false;
  autoStart = true;
  capSysAdmin = true;
  openFirewall = true;
};
  programs.appimage = {
  enable = true;
  binfmt = true;
  package = pkgs.appimage-run.override {
    extraPkgs = pkgs: with pkgs; [
      xcbutilcursor
      libxcb
    ];
  };
};
 programs.gamemode = {
  enable = false;
};
 programs.gamescope.enable = false;
  # Включает хост-модуль VirtualBox
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  users.extraGroups.vboxusers.members = [ "danil" ];

#Fonts Nerd Fonts
  fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  nerd-fonts.fira-code
];
 #etc
 services.lact.enable = true;
 services.udisks2.enable = true;
 security.polkit.enable = true;
 services.flatpak.enable = true; 
 services.gvfs.enable = true;
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?
  # =========================================================================
  #  Настройки Видеокарты NVIDIA
  # =========================================================================
  hardware.graphics = {
  enable = true;
  enable32Bit = true;  
};

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    open = true; # Ставь true только если у тебя видеокарта RTX 2000 или новее
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  

}
