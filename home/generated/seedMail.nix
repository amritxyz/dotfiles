# Writable copies (the app or a script rewrites these).
{ config, lib, pkgs, ... }:
let
  files = {
    "aerc/accounts.conf" = pkgs.writeText "seed" ''
    [Personal]
    source            = imaps://nyxvoid00%40gmail.com@imap.gmail.com:993
    source-cred-cmd   = pass mail-1
    outgoing          = smtp://nyxvoid00%40gmail.com@smtp.gmail.com:587
    outgoing-cred-cmd = pass mail-1
    default           = INBOX
    from              = Nyx Void <nyxvoid00@gmail.com>
    cache-headers     = true

    [New]
    source            = imaps://amritxyz0%40gmail.com@imap.gmail.com:993
    source-cred-cmd   = pass mail
    outgoing          = smtp://amritxyz0%40gmail.com@smtp.gmail.com:587
    outgoing-cred-cmd = pass mail
    default           = INBOX
    from              = Amrit Bhattarai <amritxyz0@gmail.com>
    cache-headers     = true
  '';
  };
in
{
  home.activation.seedMail = lib.hm.dag.entryAfter [ "writeBoundary" ] (
    lib.concatStrings (lib.mapAttrsToList (dest: src: ''
      [ -e "$HOME/.config/${dest}" ] || run install -Dm600 ${src} "$HOME/.config/${dest}"
    '') files));
}
