{ pkgs, ... }: {
  hm.programs.gpg = {
    enable = true;
    mutableKeys = true;
    mutableTrust = true;
    settings = {
      personal-digest-preferences = "SHA512 SHA384 SHA256";
      personal-cipher-preferences = "AES256 AES192 AES";
      personal-compress-preferences = "ZLIB BZIP2 ZIP Uncompressed";
      default-preference-list = "SHA512 SHA384 SHA256 AES256 AES192 AES ZLIB BZIP2 ZIP Uncompressed";
      cert-digest-algo = "SHA512";
      s2k-digest-algo = "SHA512";
      s2k-cipher-algo = "AES256";
      no-comments = true;
      no-emit-version = true;
      keyid-format = "0xlong";
      list-options = "show-uid-validity";
      with-fingerprint = true;
      use-agent = true;
    };
  };

  hm.services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-gnome3;
    sshKeys = [ "F1BC2DCE8445ED90930EDB034C450CC04F470ED1" ];
    enableSshSupport = true;
    enableScDaemon = false;
  };
}
