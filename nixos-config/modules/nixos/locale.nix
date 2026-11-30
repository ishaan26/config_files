let
  indian = "en_IN";
in
{
  time.timeZone = "Asia/Kolkata";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = indian;
    LC_IDENTIFICATION = indian;
    LC_MEASUREMENT = indian;
    LC_MONETARY = indian;
    LC_NAME = indian;
    LC_NUMERIC = indian;
    LC_PAPER = indian;
    LC_TELEPHONE = indian;
    LC_TIME = indian;
  };
}
