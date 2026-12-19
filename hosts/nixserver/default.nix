{ pkgs, features, ... }:
{
  imports = [
    ./hardware.nix
    ./system.nix
  ]
  ++ features [
    # system
    "bigscreen"

    # tools
    "zsh"
    "docker"
    "portainer"
    "git"

    # apps
    "jellyfin"
  ];

  rig.system = "x86_64-linux";
  rig.user = "musca";
  rig.group = "users";
  rig.path = "/home/musca/.config/nixserver";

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
          interface-name = "enp3s0";
          autoconnect = true;
        };
        ipv4 = {
          method = "manual";
          addresses = "192.168.0.150/24";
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
  };
}
