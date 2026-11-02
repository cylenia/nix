{ ... }: {
  services.headscale = {
    enable = true;
    address = "127.0.0.1";
    port = 8080; # default but ill be explicit
    settings = {
      server_url = "https://ts.cylenia.dev";
      trusted_proxies = [ "127.0.0.1/8" "::1/128" ];

      tls = {
        cert_path = "";
        key_path = "";
      };

      prefixes = {
        v4 = "100.64.0.0/16";
        v6 = "fd7a:115c:a1e0::/48";
        allocation = "sequential";
      };
      
      derp = {
        urls = [];
        server = {
          enabled = true;
          verify_clients = true;
          stun_listen_addr = "0.0.0.0:3478";
        };
      };

      policy = {
        mode = "file";
        # TODO: nixify the headscale policies
        path = "/var/lib/headscale/policy.json";
      };

      dns = {
        magic_dns = true;
        base_domain = "ts.home.arpa";
        override_local_dns = true;
        nameservers.global = [
          "1.1.1.1"
          "1.0.0.1"
          "2606:4700:4700::1111"
          "2606:4700:4700::1001"
        ];
      };
    };
  };
}
