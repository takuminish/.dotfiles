
# ヒストリ(履歴)の設定
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

# 補完機能を使用できるようにする
autoload -Uz compinit
compinit

# cdしたあと自動でlsする
function chpwd() { ls }

LSCOLORS=ExFxCxDxBxEgedabagacad

# 補完後、メニュー選択モードになり左右キーで移動が出来る
zstyle ':completion:*:default' menu select=2
zstyle ':completion:*' list-colors ${LSCOLORS}

# fzfの設定
export FZF_DEFAULT_OPTS='--height 40% --reverse --border'
