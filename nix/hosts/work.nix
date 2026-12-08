{ pkgs, ... }:
{
  imports = [
	  ../packages/build-essentials.nix
	  ../packages/cli-tools.nix
    ../packages/editor.nix
    ../programs
  ];
  services.ssh-agent.enable = true;
  programs.gpg.enable = true;
  services.rex.enable = true;
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
    #defaultCacheTtl = 2592000; 
    #maxCacheTtl = 2592000;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    # settings."*" = {
    #   AddKeysToAgent = "yes";
    # };
    settings = {
      "*" = {
        TCPKeepAlive = "yes";
        ServerAliveInterval = "30";
        ServerAliveCountMax = "5";
        AddressFamily = "inet";
        AddKeysToAgent = "yes";
      };
    };

    # Include external config files
    includes = [
      "/home/badr/.ssh/pux.config"
      "/home/badr/.ssh/badr.config"
    ];
  };
  home.packages = with pkgs; [unzip openbao consul-template glab k9s kubernetes-helm rclone awscli kcl at pass dig sentry-cli openssl mc];
  home.username = "badr";
  home.homeDirectory = "/home/badr";
  home.stateVersion = "26.05";
}
