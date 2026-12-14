{
  pkgs,
  inputs,
  ...
}: {
  programs.home-manager.enable = true;

  imports = [
    inputs.nix-index-database.homeModules.nix-index
    inputs.omniwm.homeManagerModules.default
  ];

  home = {
    stateVersion = "20.09";

    sessionVariables = {
      EDITOR = "hx";
      VISUAL = "hx";
      HOMEBREW_NO_AUTO_UPDATE = 1;

      # Disable Python virtualenv prompt updates, since tide takes care of that
      VIRTUAL_ENV_DISABLE_PROMPT = 1;
    };

    packages = with pkgs; [
      curlie
      dasel
      docker
      docker-credential-helpers
      gnused
      libqalculate
      just
      jq
      mas
      nh
      nil
      nixd
      nix-output-monitor
      openssl
      ripgrep
      socat
      unixtools.watch
      zstd
    ];
  };

  # Add completions for docker
  xdg.configFile."fish/completions/docker.fish".source = "${pkgs.docker.src}/contrib/completion/fish/docker.fish";

  programs.bat = {
    enable = true;
    config = {
      pager = "less -FR";
      theme = "ansi";
    };
  };

  programs.eza.enable = true;

  programs.broot.enable = true;

  programs.nix-index-database.comma.enable = true;

  # Include other SSH config files that I don't want to check in here
  programs.ssh = {
    enable = true;
    matchBlocks."*" = {
      forwardAgent = true;
    };
    includes = ["~/.ssh/config.d/*"];
  };

  programs.go.enable = true;

  targets.darwin.linkApps.enable = false;
  targets.darwin.copyApps.enable = true;
}
