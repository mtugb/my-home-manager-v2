# programs.bash = {
#   enable = true;
#   shellAliases = {
#     apt-list = ''zgrep -hE "Commandline: apt(-get)? install" /var/log/apt/history.log*'';
#   };
# };

{ config, pkgs, ... }:
{
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/nvim";
  home = {
    username = "main";
    homeDirectory = "/home/main";
    stateVersion = "26.05";
    sessionPath = [ "$HOME/.local/bin" ]; # claude などが入っている場所をPATHに追加
    packages =
      with pkgs;
      let
        my_cooool_signature = "I am Katatsumuri no gonbbeeeeee!!!! yeah!";

        editor = [ neovim ];
        cli = [
          fzf
          ripgrep
          fd
          tree
          zip
          zoxide
        ];
        media = [
          chafa
          tdf
          imagemagick
        ];

        # --- 言語ごと(LSP・フォーマッタ・処理系) ---
        nix = [
          nixd
          nixfmt
        ];
        lua = [
          lua-language-server
          stylua
        ];
        c = [
          clang-tools
          gcc
          gnumake
        ];
        java = [ jdt-language-server ];
        tex = [
          (texliveSmall.withPackages (
            ps: with ps; [
              collection-langjapanese
              minted
              listings
              latexmk
            ]
          ))
          # 上は、 ps(引数): [ ps.collection-langjapanese ](関数の戻り値)
          texlab
          tex-fmt
        ];
        toml = [ tombi ];
        web = [
          nodejs
          vtsls
          svelte-language-server
        ];
        golang = [
          go
          gopls
        ];
        python = [
          uv
          pyright # uvのpyrightはnodejsに依存していて気持ち悪い(しかも、勝手にnode環境をインストールしようとして失敗することがある)ので、nixで入れる。(ruffは普通にuvで入れる)
        ];
      in
      editor ++ cli ++ media ++ nix ++ lua ++ c ++ java ++ tex ++ toml ++ web ++ golang ++ python;
  };
  targets.genericLinux.enable = true; # nixOsじゃない環境でNixを使うための調整をオンにしてるのだ
  programs.home-manager.enable = true; # home-managerリポには、色んな人がPRを通して必要そうなアプリ一覧を登録してくれてるのだ。

  programs.tmux = {
    enable = true;
    mouse = true;
    keyMode = "vi";
    escapeTime = 10; # Neovimでエスケープキーの反応が遅くなるのを防ぐ
    extraConfig = builtins.readFile ./tmux.conf;
  };
  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh"; # または "https"
      editor = "nvim";
    };
  };
  programs.bash = {
    enable = true;
    historyControl = [ "ignoreboth" ]; # 重複・先頭スペースのコマンドを履歴に残さない
    shellAliases = {
      ".." = "cd ..";
      "n." = "nvim .";
      "sw" = "git add . && home-manager switch && git commit -m \"$(date '+%F %H:%M')\"";
      "ll" = "ls -al";
      "dl" = "cd /mnt/c/Users/main/Downloads/";
      "rioconf" = "cd /mnt/c/Users/main/AppData/Local/rio";
      "hmm" = "cd ~/.config/home-manager/";
      "ls" = "ls --color=auto";
      "l" = "ls";
      "spdf" = "SumatraPDF.exe";
      "uv-activate" = "source .venv/bin/activate";
    };
    initExtra = ''
      PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
    ''
    + builtins.readFile ./bashrc/crun.bash
    + builtins.readFile ./bashrc/pd-tp.bash
    + builtins.readFile ./bashrc/notify-wezterm-cur-pwd.bash
    + builtins.readFile ./bashrc/zoxide.bash;
  };
}

# neovimは色んな人が使うので、普通にhome.packagesに書く以外にも、programs.neovim = { enable = true } という入れ方ができるのだ。
