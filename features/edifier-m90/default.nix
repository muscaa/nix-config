{ pkgs, ... }:
{
  services.pipewire = {
    # --- Play each track at its own sample rate (rates the M90 supports) ---
    extraConfig.pipewire."10-hifi" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.allowed-rates" = [
          44100
          48000
          96000
        ];
      };
    };

    # --- Best-quality resampling when conversion is unavoidable ---
    extraConfig.pipewire-pulse."10-resample" = {
      "stream.properties" = {
        "resample.quality" = 10;
      };
    };
    extraConfig.client."10-resample" = {
      "stream.properties" = {
        "resample.quality" = 10;
      };
    };

    wireplumber.extraConfig."52-edifier-m90" = {
      # Fix: ignore the M90's broken hardware volume, control volume in software
      "monitor.alsa.rules" = [
        {
          matches = [ { "device.name" = "~alsa_card.usb-Jieli_Technology_EDIFIER_M90.*"; } ];
          actions.update-props = {
            "api.alsa.soft-mixer" = true;
          };
        }
        # Optional: never suspend the output (avoids the first second of sound getting cut off)
        {
          matches = [ { "node.name" = "~alsa_output.usb-Jieli_Technology_EDIFIER_M90.*"; } ];
          actions.update-props = {
            "session.suspend-timeout-seconds" = 0;
          };
        }
      ];
    };
  };

  # --- Keep the M90's hardware volume at max whenever it connects ---
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="sound", KERNEL=="controlC*", ATTRS{id}=="M90", RUN+="${pkgs.alsa-utils}/bin/amixer -c M90 set PCM 100%% unmute"
  '';
}
