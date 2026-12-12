{
  pkgs,
  gitName,
  gitEmail,
  ...
}:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = gitName;
      user.email = gitEmail;
      init.defaultBranch = "main";
      safe.directory = [ "/etc/nixos" ];
    };
  };

  home.packages = with pkgs; [
    bat
    fastfetch
    git
    git-cliff
    magic-wormhole
    ranger
    tmux
    tree
  ];
}
