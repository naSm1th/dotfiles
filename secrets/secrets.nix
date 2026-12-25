let
  # put the machine you want to deploy to here
  systems = {
    fiona = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOXvnCP0qkKcOivPdRmMTpBFS4PEMCbr3nrWyM+YiPgH root@nixos";
    pussinboots = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBKkHi5alvexk92T51KI9rsraKy7KUJmgkMzNlfMt/ty root@pussinboots";
  };
  # put which users should also be able to decrypt the secret
  users = {
  };
  allUsers = builtins.attrValues users;
  allSystems = builtins.attrValues systems;
in {
  "cloudflare.age".publicKeys = allUsers ++ [systems.fiona systems.pussinboots];
  "wireguardConfig.age".publicKeys = allUsers ++ [systems.pussinboots];
}

