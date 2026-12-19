{ config, pkgs, ... }:
let
  bigscreen = pkgs.kdePackages.plasma-bigscreen;
  # user = "tv";
in
{
  # Plasma base (KWin, plasma-workspace, Dolphin, Konsole, PipeWire, portals)
  services.desktopManager.plasma6.enable = true;
  # environment.plasma6.excludePackages = with pkgs.kdePackages; [
  #   elisa
  #   kate
  #   khelpcenter
  #   okular
  # ];

  # Login straight into Bigscreen
  services.displayManager = {
    sddm = {
      enable = true;
      wayland.enable = true;
    };
    sessionPackages = [ bigscreen ];
    defaultSession = "plasma-bigscreen-wayland";
    autoLogin = {
      enable = true;
      user = config.rig.user;
    };
  };

  xdg.portal.configPackages = [
    pkgs.kdePackages.xdg-desktop-portal-kde
    bigscreen
  ];

  # Apps you'll actually use on a TV
  environment.systemPackages = [
    bigscreen
    # pkgs.mpv
    # pkgs.vlc
  ];
  programs.firefox.enable = true;

  programs.kdeconnect = {
    enable = true;
  };

  # Bigscreen's settings app manages Wi-Fi / Bluetooth through these
  # networking.networkmanager.enable = lib.mkDefault true;
  # hardware.bluetooth.enable = lib.mkDefault true;

  # Remote / gamepad input handling, plus USB-CEC adapters (/dev/ttyACM*)
  hardware.uinput.enable = true;

  # Password-less TV user, only used for autologin
  # users.users.${user} = {
  #   isNormalUser = true;
  #   description = "TV";
  #   extraGroups = [
  #     "networkmanager"
  #     "video"
  #     "audio"
  #     "input"
  #     "uinput"
  #     "dialout"
  #   ];
  # };

  # No lock screen, ever
  environment.etc."xdg/kscreenlockerrc".text = ''
    [Daemon]
    Autolock=false
    LockOnResume=false
  '';

  # No KWallet password prompts (autologin never unlocks the wallet)
  environment.etc."xdg/kwalletrc".text = ''
    [Wallet]
    Enabled=false
  '';

  # It's also a server: never sleep, even with the lid closed
  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # Audio: PipeWire with PulseAudio compatibility
  services.pulseaudio.enable = false; # on NixOS older than 24.11: hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true; # handles Bluetooth audio
  };

  # Firmware, needed for audio on some Intel laptops from 2018 on
  hardware.firmware = [ pkgs.sof-firmware ];
}
