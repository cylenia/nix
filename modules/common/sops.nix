{ inputs, ... }: {
  sops.defaultSopsFile = inputs.self + /secrets.yaml;
  sops.defaultSopsFormat = "yaml";
  sops.age.keyFile = "/home/cylenia/.config/sops/age/keys.txt";
}
