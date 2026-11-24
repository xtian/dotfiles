{
  config,
  pkgs,
  primaryUser,
  kimi-cli,
  rbwConfigPath,
  system,
  ...
}:
{
  imports = [
    ./claude-code.nix
    ./codex.nix
    ./fish.nix
    ./ghostty.nix
    ./git.nix
    ./jj.nix
    ./neovim.nix
    ./opencode.nix
    ./readline.nix
    ./zed-editor.nix
  ];

  home = {
    username = primaryUser;
    homeDirectory = "/Users/${primaryUser}";
    stateVersion = "25.05";

    file = {
      ".hammerspoon/init.lua" = {
        force = true;
        text = ''
          hs.hotkey.bind({"cmd"}, "E", function()
            hs.application.launchOrFocusByBundleID("com.apple.Safari")
          end)
        '';
      };
      ".hushlogin" = {
        force = true;
        text = "";
      };
      "Library/Application Support/rbw/config.json" = {
        force = true;
        source = config.lib.file.mkOutOfStoreSymlink rbwConfigPath;
      };
      ".wgetrc" = {
        force = true;
        text = ''
          adjust_extension = on
          follow_ftp = on
          no_parent = on
          retry_connrefused = on
          robots = off
          server_response = on
          timeout = 60
          timestamping = on
          tries = 3
          trust_server_names = on
          user_agent = Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 6.1; Trident/5.0)
        '';
      };
    };

    packages = with pkgs; [
      antigravity-cli
      beam29Packages.elixir_1_20
      beam29Packages.expert
      coreutils
      deno
      difftastic
      dos2unix
      exercism
      fh
      gh
      git-extras
      lsof
      nil
      opencode
      kimi-cli.packages.${system}.kimi-cli
      nixd
      nodejs
      omp
      pnpm
      pinentry_mac
      procs
      qmk
      quint
      sequoia-sq
      tokei
      wget
      which
      whois
      yarn-berry

      (python3.withPackages (
        python-pkgs: with python-pkgs; [
          pytest
        ]
      ))
    ];
  };

  programs = {
    bat.enable = true;
    bun.enable = true;
    home-manager.enable = true;
    jq.enable = true;
    yt-dlp.enable = true;

    delta = {
      enable = true;
      enableGitIntegration = true;
    };

    direnv = {
      enable = true;
      config.global.hide_env_diff = true;
      nix-direnv.enable = true;
    };

    eza = {
      enable = true;
      enableFishIntegration = true;
      git = true;
      icons = "auto";
    };

    fzf = {
      enable = true;
      enableFishIntegration = true;
    };

    rbw.enable = true;
    ripgrep.enable = true;

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings."*" = {
        identityAgent = "'/Users/${primaryUser}/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock'";
      };
    };

    tealdeer = {
      enable = true;
      enableAutoUpdates = true;
    };

    yazi = {
      enable = true;
      enableFishIntegration = true;
      shellWrapperName = "y";
    };
  };
}
