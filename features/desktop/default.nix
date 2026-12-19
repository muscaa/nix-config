{
  config,
  inputs,
  dir,
  links,
  ...
}:
{
  imports = [
    inputs.noctalia-greeter.nixosModules.default
    inputs.umbriel.nixosModules.default
    inputs.noctalia.nixosModules.default

    ./theme.nix
  ];

  # noctalia greeter
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ config.rig.user ];
    settings = {
      appearance = {
        hide_logo = true;
        scheme_selector_position = "hidden";
      };
      keyboard = {
        layout = "us";
        numlock = false;
      };
    };
  };

  services.greetd.settings.initial_session = {
    command = "start-umbriel";
    user = config.rig.user;
  };

  services.gnome.gnome-keyring.enable = true;

  # umbriel
  programs.umbriel.enable = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.pipewire.extraConfig.pipewire."10-hifi" = {
    "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.allowed-rates" = [
        44100
        48000
        88200
        96000
      ];
    };
  };

  services.pipewire.extraConfig.pipewire-pulse."10-resample" = {
    "stream.properties" = {
      "resample.quality" = 10;
    };
  };
  services.pipewire.extraConfig.client."10-resample" = {
    "stream.properties" = {
      "resample.quality" = 10;
    };
  };

  services.pipewire.wireplumber.extraConfig."51-edifier" = {
    "monitor.alsa.rules" = [
      {
        matches = [ { "node.name" = "~alsa_output.usb-*"; } ]; # tighten using the name from `wpctl inspect <ID>`
        actions.update-props = {
          "session.suspend-timeout-seconds" = 0;
        };
      }
    ];
  };

  services.pipewire.wireplumber.extraConfig."52-edifier-volume" = {
    "monitor.alsa.rules" = [
      {
        matches = [ { "device.name" = "~alsa_card.usb-Jieli_Technology_EDIFIER_M90.*"; } ];
        actions.update-props = {
          "api.alsa.soft-mixer" = true;
        };
      }
    ];
  };

  # noctalia
  programs.noctalia = {
    enable = true;

    recommendedServices.enable = true;
  };

  systemd.tmpfiles.rules = links {
    ".config/umbriel" = "${dir}/umbriel";
    ".config/noctalia" = "${dir}/noctalia";

    # for themes, cant be set in ./theme.nix
    ".config/gtk-3.0" = "${dir}/gtk-3.0";
    ".config/gtk-4.0" = "${dir}/gtk-4.0";
    ".config/qt5ct" = "${dir}/qt5ct";
    ".config/qt6ct" = "${dir}/qt6ct";
  };
}
