_: {
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      upgrade = true;
    };

    brews = [ "cameroncooke/axe/axe" ];

    casks = [
      "1password"
      "affinity-designer"
      "affinity-photo"
      "affinity-publisher"
      "airflow"
      "android-studio"
      "appcleaner"
      "bitwarden"
      "chatgpt"
      "claude"
      "cyberduck"
      "discord"
      "figma"
      "firefox@developer-edition"
      "flux-app"
      "font-sf-mono-for-powerline"
      "gg"
      "ghostty"
      "google-chrome@beta"
      "hammerspoon"
      "iina"
      "imageoptim"
      "netbirdio/tap/netbird-ui"
      "obsidian"
      "palmier-pro"
      "rectangle"
      "sublime-merge"
      "sublime-text"
      "tailscale-app"
      "the-unarchiver"
      "transmission"
      "vlc"
      "zed"
    ];

    masApps = {
      "1Password for Safari" = 1569813296;
      "Obsidian Web Clipper" = 6720708363;
      "Telegram" = 747648890;
      "Wipr 2" = 1662217862;
    };
  };

  system.activationScripts.postActivation.text = ''
    netbird=/opt/homebrew/bin/netbird
    plist=/Library/LaunchDaemons/netbird.plist
    if [ -x "$netbird" ] && [ -f "$plist" ] \
      && [ "$(/usr/libexec/PlistBuddy -c 'Print :EnvironmentVariables:NB_DISABLE_SSH_CONFIG' "$plist" 2>/dev/null)" != "true" ]; then
      echo "configuring netbird service env..." >&2
      "$netbird" service reconfigure --service-env NB_DISABLE_SSH_CONFIG=true
    fi
  '';
}
