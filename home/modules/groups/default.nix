# home/modules/groups/default.nix
{
  imports = [
    ./cli.nix
    ./session.nix
    ./comms.nix
    ./media.nix
    ./general.nix
  ];
}
