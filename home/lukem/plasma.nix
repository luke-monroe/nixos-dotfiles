{ config, lib, pkgs, ... }:

let
  panelTheme = pkgs.runCommand "quiet-dark" { nativeBuildInputs = [ pkgs.perl ]; } ''
    themes=${pkgs.kdePackages.libplasma}/share/plasma/desktoptheme
    mkdir -p "$out/widgets"
    cp "$themes"/breeze-dark/{colors,plasmarc} "$out/"
    echo '${builtins.toJSON {
      KPlugin = { Id = "quiet-dark"; Name = "Quiet Dark"; Version = "1.0"; };
      "X-Plasma-API" = "5.0";
    }}' > "$out/metadata.json"

    gzip -dc "$themes/default/widgets/tasks.svgz" |
      sed -E '/<g id="(normal|minimized|focus)-(center|left|right|bottom|bottomleft|bottomright|topleft|topright)"/s/opacity="[^"]+"/opacity="0"/' > "$out/widgets/tasks.svg"
    gzip -dc "$themes/default/widgets/pager.svgz" |
      perl -0777 -pe 's/(<rect\b(?=[^>]*id="(?:normal-|active-(?!bottom")))[^>]*?\bopacity:)[0-9.]+/$1 0/g' > "$out/widgets/pager.svg"
  '';

  applyPalette = pkgs.writeShellScript "apply-plasma-palette" ''
    for scheme in "$HOME"/.local/share/konsole/MaterialYou{,Alt}.colorscheme; do
      [ -f "$scheme" ] || continue
      ${pkgs.gnused}/bin/sed -i -E '
        /^\[Background\]$/{n;s/^Color=.*/Color=40,44,52/;}
        /^\[BackgroundIntense\]$/{n;s/^Color=.*/Color=50,55,64/;}
      ' "$scheme"
    done

    accent=$(${pkgs.kdePackages.kconfig}/bin/kreadconfig6 --file "$HOME/.local/share/color-schemes/MaterialYouDark.colors" --group Colors:Selection --key BackgroundNormal)
    [[ $accent =~ ^#[[:xdigit:]]{6}$ ]] || exit 0
    rgb="$((16#''${accent:1:2})),$((16#''${accent:3:2})),$((16#''${accent:5:2}))"

    ${pkgs.qt6.qttools}/bin/qdbus org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript "
      for (const panel of panels()) {
        if (panel.location !== 'bottom') continue;
        panel.height = 36;
        for (const widget of panel.widgets()) {
          if (!widget.type.startsWith('org.kde.plasma.systemmonitor')) continue;
          widget.currentConfigGroup = ['SensorColors'];
          for (const key of widget.configKeys) {
            if (widget.readConfig(key) !== '$rgb') widget.writeConfig(key, '$rgb');
          }
        }
      }
    "
  '';
in
{
  xdg.dataFile."plasma/desktoptheme/quiet-dark".source = panelTheme;

  xdg.configFile."autostart/kde-material-you-colors.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=KDE Material You Colors
    Exec=kde-material-you-colors --light --pywaldark --scheme-variant 6 --konsole-opacity-dark 94 --konsole-blur --on-change-hook ${applyPalette}
    OnlyShowIn=KDE;
  '';

  programs.plasma = {
    enable = true;

    session = {
      general.askForConfirmationOnLogout = false;
      sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";
    };

    # ── Workspace & Theme ───────────────────────────────────────────────
    workspace = {
      theme = "quiet-dark";
      iconTheme = "breeze";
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
      breezerc.Style.MenuOpacity = 94;
      kdeglobals.KDE.AnimationDurationFactor = 0.75;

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

      # KWin Effects (Blur, Night Color)
      "kwinrc"."NightColor"."Active" = true;
      "kwinrc"."Plugins" = {
        "blurEnabled" = true;
        "wobblywindowsEnabled" = false;
        "minimizeallEnabled" = true;
        "mousetilerEnabled" = true;
      };
      "kwinrc"."Effect-blur"."BlurStrength" = 10;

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
