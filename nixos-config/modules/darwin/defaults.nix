# macOS preferences (`defaults write ...`). Log out and back in after the
# first switch for all of them to take effect.
{ user, ... }:
{
  system.defaults = {
    dock = {
      autohide = false;
      show-recents = false;
      minimize-to-application = true;
      enable-spring-load-actions-on-all-items = true;
      persistent-apps = [
        "/System/Applications/Apps.app"
        "/Applications/Bitwarden.app"
        "/System/Cryptexes/App/System/Applications/Safari.app"
        "/Applications/Brave Browser.app"
        "/Applications/Zen.app"
        "/Applications/WhatsApp.app"
        "/System/Applications/Mail.app"
        "/Applications/Microsoft Word.app"
        "/Applications/Microsoft Excel.app"
        "/System/Applications/Notes.app"
        "/System/Applications/App Store.app"
        "${user.home}/Applications/Home Manager Apps/Ghostty.app"
        "/System/Applications/System Settings.app"
      ];
    };

    finder = {
      AppleShowAllExtensions = true;
      ShowPathbar = true;
      ShowStatusBar = true;
      FXEnableExtensionChangeWarning = false;
      FXPreferredViewStyle = "list";
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleIconAppearanceTheme = "RegularDark";
      KeyRepeat = 2;
      InitialKeyRepeat = 20;
      ApplePressAndHoldEnabled = false;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      AppleShowAllFiles = false;
      AppleShowScrollBars = "Automatic";
      NSDocumentSaveNewDocumentsToCloud = false;
      NSNavPanelExpandedStateForSaveMode2 = true;
    };

    trackpad = {
      Clicking = true;
      TrackpadThreeFingerDrag = false;
    };

    controlcenter = {
      BatteryShowPercentage = true;
      Bluetooth = true;
    };
  };

  system.keyboard = {
    enableKeyMapping = true;
    swapLeftCtrlAndFn = false;
  };
}
