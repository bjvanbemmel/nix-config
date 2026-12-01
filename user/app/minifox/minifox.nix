{ ... }:

{
  programs.minifox = {
    enable = true;
    # gnome.nix already owns "org/gnome/shell".enabled-extensions, so the
    # extension's uuid is added there instead of via programs.gnome-shell.
    registerExtension = false;
  };
}
