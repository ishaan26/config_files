{
  # GPG agent doubles as the SSH agent; pcscd is needed for smartcards/YubiKeys.
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
  services.pcscd.enable = true;
}
