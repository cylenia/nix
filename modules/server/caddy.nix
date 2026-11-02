{ ... }: {
  services.caddy = {
    enable = true;
    email = "me@cylenia.dev";
    virtualHosts."http://ts.cylenia.dev".extraConfig = ''
      handle /generate_204 {
        respond 204
      }

      handle * {
        redirect https://{host}{uri}
      }
    '';
    virtualHosts."https://ts.cylenia.dev".extraConfig = ''
      reverse_proxy 127.0.0.1:8080 {
        header_up True-Client-IP {remote_host}
        header_up X-Real-IP {remote_host}
      }
    '';
  };
}
