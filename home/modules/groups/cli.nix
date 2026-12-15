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

  programs.jujutsu = {
    enable = true;
    settings.user = {
      name = gitName;
      email = gitEmail;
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
