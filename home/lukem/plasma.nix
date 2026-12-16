{ config, lib, pkgs, ... }:

{
  xdg.configFile."autostart/kde-material-you-colors.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=KDE Material You Colors
    Exec=kde-material-you-colors --light
    OnlyShowIn=KDE;
  '';

  programs.plasma = {
    enable = true;

    # ── Workspace & Theme ───────────────────────────────────────────────
    workspace = {
      theme = "breeze-dark";
    };

    # ── Input Devices ───────────────────────────────────────────────────
    input.keyboard.numlockOnStartup = "on";


    # ── Shortcuts & Keybindings ─────────────────────────────────────────
    shortcuts = {
      # KWin window management
      kwin = {
        "Walk Through Windows" = "Alt+Tab";
        "Walk Through Windows (Reverse)" = "Alt+Shift+Tab";
        "Overview" = [ "Meta+Tab" ];
        "MinimizeAll" = "Meta+`";
      };

      # Media Playback
      mediacontrol = {
        "nextmedia" = [ "Media Next" "Meta+N" ];
        "pausemedia" = "Media Pause";
        "playpausemedia" = [ "Media Play" "Meta+Space" ];
        "previousmedia" = [ "Media Previous" "Meta+B" ];
        "seekforwardmedia" = "Media Fast Forward";
        "seekbackwardmedia" = "Media Rewind";
        "stopmedia" = "Media Stop";
      };

      # Volume & Audio
      kmix = {
        "increase_volume" = "Volume Up";
        "decrease_volume" = "Volume Down";
        "increase_volume_small" = "Shift+Volume Up";
        "decrease_volume_small" = "Shift+Volume Down";
        "mute" = "Volume Mute";
        "mic_mute" = [ "Microphone Mute" "Meta+Volume Mute" ];
        "increase_microphone_volume" = "Microphone Volume Up";
        "decrease_microphone_volume" = "Microphone Volume Down";
      };

    };

    # ── Custom Config Files (rc / ini) ──────────────────────────────────
    configFile = {
      # KRunner Settings
      "krunnerrc" = {
        
        "Plugins" = {
          "browserhistoryEnabled" = false;
          "browsertabsEnabled" = false;
          "krunner_appstreamEnabled" = false;
          "krunner_bookmarksrunnerEnabled" = false;
          "krunner_sessionsEnabled" = false;
        };
        "Plugins/Favorites" = {
          "plugins" = "calculator,org.kde.datetime,krunner_powerdevil,krunner_services,krunner_shell,krunner_systemsettings";
        };
      };

      # Keyboard: Swap Caps Lock and Escape
      "kxkbrc"."Layout"."Options" = "caps:swapescape";
      "kxkbrc"."Layout"."ResetOldOptions" = true;

      # Mouse & Touchpad settings
      "kcminputrc"."Libinput/2/7/SynPS\\/2 Synaptics TouchPad" = {
        "NaturalScroll" = true;
        "PointerAcceleration" = 0.460;
        "ScrollFactor" = 0.5;
      };
      "kcminputrc"."Libinput/1133/16493/Logitech M705" = {
        "PointerAcceleration" = "-0.100";
        "PointerAccelerationProfile" = 2;
        "ScrollFactor" = 0.5;
      };


      # Window Behavior & Focus
      "kwinrc"."Windows" = {
        "FocusPolicy" = "FocusFollowsMouse";
      };

      # Window Decorations & Titlebar buttons
      "kwinrc"."org.kde.kdecoration2" = {
        "BorderSize" = "None";
        "BorderSizeAuto" = false;
        "ButtonsOnLeft" = "SFB";
        "ButtonsOnRight" = "IAX";
        "theme" = "Breeze";
      };

      # KWin Effects (Wobbly windows, Blur, Night Color)
      "kwinrc"."NightColor"."Active" = true;
      "kwinrc"."Plugins" = {
        "blurEnabled" = true;
        "wobblywindowsEnabled" = true;
        "minimizeallEnabled" = true;
        "mousetilerEnabled" = true;
      };
      "kwinrc"."Effect-blur"."BlurStrength" = 10;
      "kwinrc"."Effect-wobblywindows" = {
        "AdvancedMode" = true;
        "Drag" = 69;
        "MoveFactor" = 22;
        "ResizeWobble" = false;
        "Stiffness" = 13;
      };

      # MouseTiler KWin script
      "kwinrc"."Script-mousetiler" = {
        "popupGridAt" = 1;
        "revealMargin" = 100;
        "showHintHint" = false;
        "tilerVisibility" = 3;
        "verticalAlignment" = 0;
      };

      # Window Rules
      kwinrulesrc."General".count = 2;
      kwinrulesrc."General".rules = "391f588d-7088-4d68-90ad-b89bcd6aa4c8,12502159-752d-4e96-b51b-31bc40f84b0d";

      kwinrulesrc."391f588d-7088-4d68-90ad-b89bcd6aa4c8".Description = "Zen Browser on all Desktops";
      kwinrulesrc."391f588d-7088-4d68-90ad-b89bcd6aa4c8".desktops = "\\0";
      kwinrulesrc."391f588d-7088-4d68-90ad-b89bcd6aa4c8".desktopsrule = 2;
      kwinrulesrc."391f588d-7088-4d68-90ad-b89bcd6aa4c8".types = 1;
      kwinrulesrc."391f588d-7088-4d68-90ad-b89bcd6aa4c8".wmclass = "zen";
      kwinrulesrc."391f588d-7088-4d68-90ad-b89bcd6aa4c8".wmclassmatch = 1;

      kwinrulesrc."12502159-752d-4e96-b51b-31bc40f84b0d".Description = "Darkbar for Spotify";
      kwinrulesrc."12502159-752d-4e96-b51b-31bc40f84b0d".decocolor = "BreezeDark";
      kwinrulesrc."12502159-752d-4e96-b51b-31bc40f84b0d".decocolorrule = 2;
      kwinrulesrc."12502159-752d-4e96-b51b-31bc40f84b0d".wmclass = "spotify";
      kwinrulesrc."12502159-752d-4e96-b51b-31bc40f84b0d".wmclassmatch = 1;
    };
  };
}
