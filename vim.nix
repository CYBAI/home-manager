{ config, pkgs, ... }:

{
  programs.vim = {
    enable = true;

    # Avoid broken GTK2 GUI build on macOS; retain full terminal features.
    packageConfigurable = pkgs.vim-full.override { guiSupport = "none"; };

    plugins = with pkgs.vimPlugins; [
      nerdtree
    ];

    settings = {
      number = true;
      tabstop = 2;
      expandtab = true;
    };

    extraConfig = ''
      set smartindent
      set softtabstop=2
      set shiftwidth=2

      set incsearch
      set hls

      set backspace=indent,eol,start
    '';
  };
}
