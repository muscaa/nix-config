{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # git/github
    gh
    gnupg
  ];

  # ssh
  services.openssh.enable = true;

  # git/github
  programs = {
    gnupg.agent.enable = true;
    git = {
      enable = true;
      config = {
        # user = {
        #   name = "Musca Mihail";
        #   email = "muscamihaill@gmail.com";
        #   signingkey = "BD6BA5ED89E12513";
        # };
        commit.gpgsign = true;
        tag.gpgsign = true;
      };
    };
  };
}
