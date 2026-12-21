#home.nix
{ config, pkgs, inputs, lib, ... }:

let
  pkgs-unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
  pkgs-stale = pkgs.stale; # overlay defined in hosts/thinkpad/configuration.nix

  obsidianOpen = pkgs.writeShellApplication {
    name = "obsidian-open";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.python3
      pkgs-unstable.obsidian
    ];
    text = builtins.readFile ../../scripts/obsidian-open;
  };
in

{
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
    ./plasma.nix
  ];

  home.username = "lukem";
  home.homeDirectory = "/home/lukem";
  home.stateVersion = "25.05";

  programs.vscode = {
    enable = true;
    package = pkgs-unstable.vscode;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      # continue.continue
      # Note: google-antigravity is installed directly via VS Code marketplace
      davidanson.vscode-markdownlint
      arcticicestudio.nord-visual-studio-code
      mkhl.direnv
    ];
    # profiles.default.userSettings = {
    #   "workbench.externalBrowser" = "zen";
    #   "keyboard.dispatch" = "keyCode";
    #   "workbench.colorTheme" = "Nord";
    #   "terminal.integrated.commandsToSkipShell" = [
    #     "-workbench.action.terminal.focusFind"
    #   ];
    # };
  };

  home.packages = with pkgs; [
    # browsers
    firefox
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser
    chromium

    # dev tools
    pkgs-stale.distrobox
    # pkgs-unstable.antigravity-cli
    # pkgs-unstable.antigravity-ide
    pkgs-unstable.antigravity-hub
    pkgs-unstable.claude-code
    
    # media
    pkgs-stale.spotify
    #librepods
    discord

    # office tools
    #libreoffice
    pkgs-stale.onlyoffice-desktopeditors
    obsidian
    obsidianOpen
    
    # media tools
    pkgs-stale.davinci-resolve
    pkgs-stale.video-downloader
    pkgs-stale.yt-dlp
    pkgs-stale.yt-dlg
    pkgs-stale.vlc
    pkgs-stale.handbrake
    pkgs-stale.remmina

    # utilities
    pkgs-unstable.kde-material-you-colors
    pkgs-stale.dropbox
    #incron -- automated davinci script
    pkgs-stale.ffmpeg
    pkgs-stale.calibre
    pkgs-stale.usbutils
    pkgs-stale.grsync
    pkgs-stale.dnsutils

    # other apps
    pkgs-stale.safeeyes
    pkgs-stale.moonlight-qt

    # kde apps
    pkgs-stale.kdePackages.kclock
    pkgs-stale.kdePackages.isoimagewriter
    pkgs-stale.kdePackages.kcalc
    pkgs-stale.kdePackages.filelight
    pkgs-stale.kdePackages.kamoso
    pkgs-stale.kdePackages.kcolorchooser
    # these apps are already included with plasma
    #kdePackages.dolphin
    #kdePackages.dolphin-plugins
    #kdePackages.baloo-widgets
    #kdePackages.kate
    #kdePackages.ktexteditor
    #kdePackages.konsole
    #kdePackages.kwin-x11
    #kdePackages.elisa
    #kdePackages.gwenview
    #kdePackages.okular
    #kdePackages.ffmpegthumbs
    #kdePackages.ark
    #kdePackages.spectacle
    #kdePackages.krdp
    #kdePackages.partitionmanager
    #kdePackages.system-monitor
  ];


  # Make markdown automatically open in Obsidian
  xdg.desktopEntries."obsidian-markdown-open" = {
    name = "Open in Obsidian";
    genericName = "Markdown Viewer";
    exec = "${obsidianOpen}/bin/obsidian-open %F";
    icon = "obsidian";
    terminal = false;
    categories = [ "Utility" "TextEditor" ];
    mimeType = [ "text/markdown" "text/x-markdown" "application/x-md" ];
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      # Markdown
      "text/markdown" = [ "obsidian-markdown-open.desktop" ];
      "text/x-markdown" = [ "obsidian-markdown-open.desktop" ];
      "application/x-md" = [ "obsidian-markdown-open.desktop" ];

      # Web Browser
      "text/html" = [ "zen.desktop" ];
      "x-scheme-handler/http" = [ "zen.desktop" ];
      "x-scheme-handler/https" = [ "zen.desktop" ];
      "x-scheme-handler/about" = [ "zen.desktop" ];
      "x-scheme-handler/unknown" = [ "zen.desktop" ];

      # PDF
      "application/pdf" = [ "zen.desktop" ];

      # Office Documents
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/msword" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.ms-excel" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.ms-powerpoint" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.oasis.opendocument.text" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.oasis.opendocument.spreadsheet" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.oasis.opendocument.presentation" = [ "onlyoffice-desktopeditors.desktop" ];

      # Code / Text Editing
      "text/plain" = [ "org.kde.kate.desktop" ];
      "application/json" = [ "code.desktop" ];
      "application/xml" = [ "code.desktop" ];
      "text/xml" = [ "code.desktop" ];
      "text/x-c" = [ "code.desktop" ];
      "text/x-c++" = [ "code.desktop" ];
      "text/x-python" = [ "code.desktop" ];
      "application/x-shellscript" = [ "code.desktop" ];
      "text/x-shellscript" = [ "code.desktop" ];
      "text/x-nix" = [ "code.desktop" ];

      # Video
      "video/mp4" = [ "vlc.desktop" ];
      "video/mkv" = [ "vlc.desktop" ];
      "video/x-matroska" = [ "vlc.desktop" ];
      "video/webm" = [ "vlc.desktop" ];
      "video/quicktime" = [ "vlc.desktop" ];
      "video/x-msvideo" = [ "vlc.desktop" ];
      "video/mpeg" = [ "vlc.desktop" ];
      "video/ogg" = [ "vlc.desktop" ];
    };
  };

  home.shellAliases = {
    btw = "echo i use nixos, btw";
    nix-a = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#thinkpad";
    nix-u = "nix flake update --flake ~/nixos-dotfiles && sudo nixos-rebuild switch --flake ~/nixos-dotfiles#thinkpad";
    distro = "exec distrobox enter";
    charge-full = "sudo tlp fullcharge BAT0";
    charge-reset = "sudo tlp setcharge";
  };

  programs.bash = {
    enable = true;
		initExtra = ''
		  # echo git config on start
			# [[ $- == *i* ]] && {
			# 	echo "Git profile:"
			# 	git config user.email
			# }

		'';
	};

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history.size = 10000;

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "robbyrussell";
    };

    initContent = ''
      # echo git config on start
      # [[ $- == *i* ]] && {
      #   echo "Git profile:"
      #   git config user.email
      # }
    '';
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };
}
