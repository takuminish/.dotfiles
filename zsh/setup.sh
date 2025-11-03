#!/bin/bash

###########################################
#
# zsh設定セットアップスクリプト
#
#############################################

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CONFIG_DIR="$SCRIPT_DIR"
HOME_DIR="$HOME"

echo "zsh設定のセットアップを開始します..."

# zshがインストールされているかチェック
if ! command -v zsh &> /dev/null; then
    echo "エラー: zshがインストールされていません。"
    echo "macOSの場合: brew install zsh"
    echo "Ubuntuの場合: sudo apt install zsh"
    exit 1
fi

# 必要なディレクトリを作成
echo "必要なディレクトリを作成しています..."
mkdir -p "$HOME_DIR/.zsh.d"

# 設定ファイルをシンボリックリンクで作成
echo "設定ファイルをシンボリックリンクで作成しています..."
ln -sf "$ZSH_CONFIG_DIR/.zshrc" "$HOME_DIR/.zshrc"
if [ -d "$ZSH_CONFIG_DIR/.zsh.d" ]; then
    for file in "$ZSH_CONFIG_DIR/.zsh.d/"*; do
        if [ -f "$file" ]; then
            ln -sf "$file" "$HOME_DIR/.zsh.d/$(basename "$file")"
        fi
    done
fi

# 依存関係のチェックと案内
echo ""
echo "依存関係のチェック:"

# exa (ls の代替コマンド)
if ! command -v exa &> /dev/null; then
    echo "推奨: exa をインストールしてください (ls の代替)"
    echo "  macOS: brew install exa"
    echo "  Ubuntu: sudo apt install exa"
fi

# fzf (ファジー検索)
if ! command -v fzf &> /dev/null; then
    echo "推奨: fzf をインストールしてください (ファジー検索)"
    echo "  macOS: brew install fzf"
    echo "  Ubuntu: sudo apt install fzf"
fi

# デフォルトシェルをzshに変更するかの確認
echo ""
read -p "デフォルトシェルをzshに変更しますか？ (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ "$SHELL" != "$(which zsh)" ]; then
        echo "デフォルトシェルをzshに変更しています..."
        chsh -s $(which zsh)
        echo "変更完了！新しいターミナルセッションで有効になります。"
    else
        echo "既にzshがデフォルトシェルに設定されています。"
    fi
fi

echo ""
echo "セットアップが完了しました！"
echo "新しいターミナルセッションを開くか、以下のコマンドを実行してください："
echo "  source ~/.zshrc"