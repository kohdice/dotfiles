{ ... }:

{
  homebrew = {
    enable = true;

    onActivation = {
      # Track the latest Homebrew releases on every switch. Both are needed:
      # without autoUpdate, upgrade only sees the versions known at the last
      # manual `brew update`.
      autoUpdate = true;
      cleanup = "zap";
      upgrade = true;
    };

    brews = [
      # Not taken from nixpkgs, whose package lags behind upstream releases.
      "container"
    ];

    casks = [
      "coteditor"
      "ghostty"
      "google-chrome"
      "karabiner-elements"
      "scroll-reverser"
      "tailscale-app"
    ];
  };
}
