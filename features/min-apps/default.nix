{
  inputs,
  pkgs,
  dir,
  links,
  ...
}:
{
  imports = [ inputs.luciole.nixosModules.default ];

  environment.systemPackages = with pkgs; [
    # terminal
    kitty

    # file explorer
    nautilus

    # ide
    vscode

    # image viewer
    loupe
  ];

  # printing
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # files
  programs.luciole.enable = true;
  services.gvfs.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
    };
  };

  # browser
  programs.firefox = {
    enable = true;
  };

  # network file transfer
  programs.localsend = {
    enable = true;
  };

  systemd.tmpfiles.rules = links {
    ".config/kitty" = "${dir}/kitty";
  };
}
