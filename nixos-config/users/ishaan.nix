# Identity of the primary user. Everything that differs between people lives
# here, so bootstrapping for a different account means editing one file
# (install-mac.sh rewrites `username` automatically).
{
  username = "ishaan";
  fullName = "Ishaan Goel";
  email = "ishaangoel.99@gmail.com";

  # GPG key used to sign git commits.
  signingKey = "0E6951900DED125D";

  # Checkout location of this repository, relative to $HOME. nh reads the
  # flake from here, and some shell helpers jump to it.
  configRepo = "Documents/Github/config_files";
}
