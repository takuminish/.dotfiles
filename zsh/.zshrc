###########################################
#
# zshrc設定
#
#############################################

# 色を使用できるようにする
autoload -Uz colors
colors

# 起動時にロゴを表示する
source ~/.zsh.d/startlogo.zsh

# エイリアスを設定する
source ~/.zsh.d/alias.zsh

# zshのオプションを設定する
source ~/.zsh.d/option.zsh

# プロンプトをいい感じに表情する
source ~/.zsh.d/leftprompt.zsh
