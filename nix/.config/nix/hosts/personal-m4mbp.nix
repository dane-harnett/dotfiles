{ config, ... }:

{
  environment.systemPath = [
    "${config.homebrew.prefix}/bin"
    "${config.homebrew.prefix}/sbin"
  ];

  system = {
    primaryUser = "dane";

    defaults = {
      NSGlobalDomain.AppleInterfaceStyle = "Dark";
      NSGlobalDomain._HIHideMenuBar = false;

      dock.autohide = true;

      finder = {
        AppleShowAllExtensions = true;
        AppleShowAllFiles = true;
        FXPreferredViewStyle = "clmv";
      };

      spaces.spans-displays = true;
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    enableGlobalCompInit = false;
    enableBashCompletion = false;
    promptInit = "";
  };

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };

  homebrew = {
    enable = true;
    global.brewfile = true;

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };
  };

  home-manager.backupFileExtension = "backup";

  users.users.dane.home = "/Users/dane";
  # home.homeDirectory = "/Users/${userSettings.userName}";
  aerospace.enable = true;
  antidote.enable = true;
  antigravity-cli.enable = true;
  atuin.enable = true;
  bitwarden.enable = true;
  # borders.enable = true;
  carapace.enable = true;
  cargo.enable = true;
  chatgpt.enable = true;
  cmux.enable = true;
  codex.enable = true;
  docker.enable = true;
  discord.enable = true;
  eza.enable = true;
  fd.enable = true;
  ffmpeg.enable = true;
  fluidvoice.enable = true;
  fnm.enable = true;
  font-jetbrains-mono-nerd-font.enable = true;
  fx-cast-bridge.enable = true;
  fzf.enable = true;
  ghostty.enable = true;
  gnu-sed.enable = true;
  godot.enable = true;
  harper.enable = true;
  helium-browser.enable = true;
  karabiner-elements.enable = true;
  leader-key.enable = true;
  neovim.enable = true;
  neovim.packageSource = "brew";
  nix-tools.enable = true;
  obs.enable = true;
  oh-my-posh.enable = true;
  opencode.enable = true;
  pi-coding-agent.enable = true;
  protonvpn.enable = true;
  raycast.enable = false;
  ripgrep.enable = true;
  slack.enable = true;
  stow.enable = true;
  there.enable = true;
  tmux.enable = false;
  todoist.enable = true;
  tree-sitter-cli.enable = true;
  util-linux.enable = true;
  vlc.enable = true;
  # vscode.enable = true;
  wezterm.enable = true;
  wezterm.nightly = true;
  wget.enable = true;
  yazi.enable = true;
  yt-dlp.enable = true;
  zoxide.enable = true;
}
