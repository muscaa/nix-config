{ pkgs, features, ... }:
{
  imports = [
    ./hardware.nix
    ./system.nix
    ./fixes.nix
  ]
  ++ features [
    # system
    "plymouth"
    "desktop"
    "nix-ld"
    "edifier-m90"

    # tools
    "zsh"
    "dev-tools"
    "docker"
    "playwright"

    # apps
    "discord"
    "min-apps"
    "spotify"
    "steam"
    "sunshine"
    "prismlauncher"
    "gale"
  ];

  rig.system = "x86_64-linux";
  rig.user = "musca";
  rig.group = "users";
  rig.path = "/home/musca/.config/nixos";

  # users
  users.defaultUserShell = pkgs.zsh;
  users.users."musca" = {
    isNormalUser = true;
    description = "musca";
    extraGroups = [
      "networkmanager"
      "wheel"
      "dialout"
    ];
  };

  # network config
  networking = {
    useDHCP = false;
    firewall.enable = false;

    networkmanager = {
      enable = true;
      ensureProfiles.profiles.wired = {
        connection = {
          id = "wired";
          type = "ethernet";
          interface-name = "enp115s0";
          autoconnect = true;
        };
        ipv4 = {
          method = "manual";
          addresses = "192.168.0.100/24";
          gateway = "192.168.0.1";
          dns = "192.168.0.1;1.1.1.1";
        };
        ipv6.method = "auto";
      };
    };
  };

  # extra boot options
  boot.loader.systemd-boot = {
    enable = true;
    edk2-uefi-shell.enable = true;
    windows."11" = {
      title = "Windows 11";
      efiDeviceHandle = "HD0b";
    };
  };
}
