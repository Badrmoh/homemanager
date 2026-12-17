{ unstable, ... }:
{
  home.packages = [ unstable.neovim ];
  xdg.configFile."nvim".source = ../../dotfiles/config/nvim;
}
