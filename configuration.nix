# /mnt/etc/nixos/configuration.nix
{ config, pkgs, ... }:

{
  imports =
    [
      # Automatically generated hardware and disk configuration
      ./hardware-configuration.nix
    ];


  # ---------------------------------------------------------------------------
  # Bootloader (UEFI / systemd-boot)
  # ---------------------------------------------------------------------------
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ---------------------------------------------------------------------------
  # Networking & Hostname
  # ---------------------------------------------------------------------------
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # ---------------------------------------------------------------------------
  # Nix Package Manager Settings (Flakes & Garbage Collection)
  # ---------------------------------------------------------------------------
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];

    substituters = [
      "https://mirror.yandex.ru/nixos"
    ];
  };

  # Automatic garbage collection for old generations
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # ---------------------------------------------------------------------------
  # Time Zone & Localization (US profile)
  # ---------------------------------------------------------------------------
  # US Eastern Time (prevents timezone/IP leaks when using US proxies/VPNs)
  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # ---------------------------------------------------------------------------
  # Display Server & Desktop Environment (KDE Plasma 6)
  # ---------------------------------------------------------------------------
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      # If you need a secondary layout later, you can add it via KDE GUI Settings
      # or uncomment the lines below:
      layout = "us,ru";
      options = "grp:alt_shift_toggle";
    };
  };

  # Enable SDDM display manager and KDE Plasma 6
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # ---------------------------------------------------------------------------
  # Audio Subsystem (PipeWire)
  # ---------------------------------------------------------------------------
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ---------------------------------------------------------------------------
  # User Account
  # ---------------------------------------------------------------------------
  users.users.sueta = {
    isNormalUser = true;
    description = "sueta";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
    packages = with pkgs; [
      firefox
      vscode
      telegram-desktop
      obsidian
      vlc
      tor-browser
      
    ];
  };

  # ---------------------------------------------------------------------------
  # System Packages
  # ---------------------------------------------------------------------------
  # Allow non-free / proprietary packages
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # Core CLI tools
    git
    neovim
    wget
    curl
    htop
    btop
    fastfetch
    tree
    pciutils
    usbutils

    # Development utilities
    python3
    gnumake
    gcc
  ];

  # Initial system release version
  system.stateVersion = "26.05";
}
