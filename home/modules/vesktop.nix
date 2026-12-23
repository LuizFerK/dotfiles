{ config, ... }:

let
  vesktopDir = "${config.xdg.configHome}/vesktop";
in
{
  # NOTE(LuizFerK): Vesktop rewrites its settings files at runtime, replacing the
  # symlinks; without force, activation fails once a stale .backup exists.
  home.file."${vesktopDir}/settings.json".force = true;
  home.file."${vesktopDir}/settings/settings.json".force = true;

  programs.vesktop = {
    enable = true;

    settings = {
      autoUpdate = true;
      autoUpdateNotification = true;
      frameless = false;
      winCtrlQ = false;
      disableMinSize = false;
      winNativeTitleBar = false;
    };

    vencord = {
      themes.Midnight = builtins.readFile ../../configs/vesktop-theme.css;

      settings = {
        transparent = true;
        useQuickCss = true;
        themeLinks = [ ];
        enabledThemes = [ "Midnight.css" ];
        enableReactDevtools = false;
        plugins = {
          CommandsAPI.enabled = true;
        };
        notifications = {
          timeout = 5000;
          position = "bottom-right";
          useNative = "not-focused";
          logLimit = 50;
        };
        cloud = {
          authenticated = false;
          url = "https://api.vencord.dev/";
          settingsSync = false;
          settingsSyncVersion = 1718512206716;
        };
      };
    };
  };
}
