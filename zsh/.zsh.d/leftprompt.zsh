# ======================================
# ZSH LEFT PROMPT CONFIGURATION
# ======================================

# Git VCS情報の設定
autoload -Uz vcs_info
setopt prompt_subst

# Git情報のスタイル設定
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' stagedstr "%F{yellow}"       # ステージング済み変更
zstyle ':vcs_info:git:*' unstagedstr "%F{red}"        # 未ステージング変更
zstyle ':vcs_info:*' formats "%F{green}%c%u \ue0a0[%b-branch]%f"
zstyle ':vcs_info:*' actionformats '[%b|%a]'

# ======================================
# 顔文字設定 (Aqours風)
# ======================================
FACE=(
    "从/*^ヮ^§从 <"      # 高海千歌
    "ﾒｲ*,> _ <,ﾘ < "     # 桜内梨子
    "∫∫( c||^ヮ^|| <"    # 松浦果南
    "|c||^.- ^|| <"      # 黒澤ダイヤ
    "(*> ᴗ •*)ゞ <"     # 渡辺曜
    "¶cﾘ˘ヮ˚) < "       # 津島善子
    "ﾉcﾉ,,･o･,,ﾉﾚ <"    # 国木田花丸
    "ﾉξｿ>ω<ﾊ6 <"       # 小原鞠莉
    "⌒°( ^ω^)°⌒ <"     # 黒澤ルビィ
)

# ランダム値の初期化
RANDOM="$(echo $(( $(od -vAn -N4 -tu4 < /dev/random))))"

# ======================================
# プロンプト全体の構成
# ======================================
PROMPT='$(left-prompt-top)
$(left-prompt-middle)
$(left-prompt-bottom ${RANDOM})'

ipcolor="magenta"
usernamecolor="green"
currentpathcolor="cyan"
gitbranchcolor="black"
shellcolor="white"
arrow="\ue0b0"



left-prompt-top() {
  echo "$(ip-view)%K{${usernamecolor}}%F{${ipcolor}}${arrow}%f$(username-view)%k%F{${usernamecolor}}%K{${currentpathcolor}}${arrow}%f $(current-path-view)%F{${currentpathcolor}}%K{${gitbranchcolor}}${arrow}%f$(git-branch-view)%k%F{${gitbranchcolor}}${arrow}%f"
}

left-prompt-middle() {
  echo "$(shell-view)%F{${shellcolor}}%K${arrow}"
}

left-prompt-bottom() {
  echo "%(?.%B%F{green}.%B%F{blue})%(?!$FACE[$1 % ${#FACE[@]} + 1] !|c||^.- ^|| < ぶっぶーですわ )%f%b"
}

# ======================================
# プロンプト要素表示関数
# ======================================

# IPアドレス表示 (ローカルホスト以外の最初のIPを取得)
ip-view() {
    local ip_address
    ip_address=$(ifconfig | grep -w "inet" | grep -v "127.0.0.1" | head -1 | awk '{print $2}')
    echo "%K{${ipcolor}}%F{white}${ip_address}%f%k"
}

# ユーザー名表示
username-view() {
    echo "%K{${usernamecolor}}%F{black}  [%n] %f%k"
}

# カレントディレクトリパス表示
current-path-view() {
    echo "%K{${currentpathcolor}}%F{black}%d%f%k"
}

# Gitブランチ情報表示
git-branch-view() {
    if [[ -z ${vcs_info_msg_0_} ]]; then
        # Gitリポジトリでない場合
        echo '%F{white} \ue0a0 [no-branch]%f'
    else
        # Gitブランチ情報がある場合
        echo " ${vcs_info_msg_0_}"
    fi
}

# 現在のシェル名表示
shell-view() {
    local shell_name
    shell_name=$(basename "$SHELL")
    echo "%K{${shellcolor}}%F{black}${shell_name}%f%k"
}

# ======================================
# インタラクティブ機能
# ======================================

# エンターキー押すたびに顔文字をランダムに変化させる関数
change-face-on-enter() {
    zle accept-line
    # バッファが空の場合（空エンターの場合）
    if [[ -z "$BUFFER" ]]; then
        echo ""
        # 新しいランダム値を生成
        RANDOM="$(echo $(( $(od -vAn -N4 -tu4 < /dev/random) )))"
        # プロンプトを更新
        PROMPT='$(left-prompt-top)
$(left-prompt-middle)
$(left-prompt-bottom ${RANDOM})'
    fi
}

# ======================================
# フック関数とキーバインド設定
# ======================================

# プロンプト表示前にGit情報を更新
precmd() {
    vcs_info
}

# ウィジェットとして関数を登録
zle -N change-face-on-enter

# エンターキーにchange-face-on-enter関数をバインド
bindkey '^M' change-face-on-enter

