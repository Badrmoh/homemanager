{ pkgs, rexModule, ... }:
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
  programs.rex.sshGuard = false;
  home.username = "badr";
  home.homeDirectory = "/home/badr";
  home.stateVersion = "26.05";
}
