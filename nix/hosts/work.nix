{ pkgs, unstable, rexModule, ... }:
{
  imports = [
	  ../packages/build-essentials.nix
	  ../packages/cli-tools.nix
    ../packages/editor.nix
    ../programs
    rexModule
  ];
  programs.rex.enable = true;
  services.rex.enable = true;
  programs.rex.sshGuard = true;
  services.ssh-agent.enable = true;
  programs.gpg.enable = true;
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
  # pbcopy on top of `osc` (OSC 52 clipboard, works over SSH/tmux)
  home.packages = let
    pbcopy = pkgs.writeShellScriptBin "pbcopy" ''exec ${pkgs.osc}/bin/osc copy "$@"'';
  in [pbcopy pkgs.osc] ++ (with pkgs; [unzip openbao consul-template glab k9s kubernetes-helm rclone awscli2 kcl at pass dig sentry-cli openssl unstable.ddev]);
  home.username = "badr";
  home.homeDirectory = "/home/badr";
  home.stateVersion = "26.11";
}
