#!/bin/bash

###########################################
#
# zsh設定セットアップスクリプト
#
#############################################

set -e

ZSH_CONFIG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "========================================"
echo "🔧 zsh設定セットアップ"
echo "========================================"
echo ""
echo "📋 セットアップ項目:"
echo "  □ zsh のインストール確認"
echo "  □ 設定ファイルのシンボリンク作成"  
echo "  □ デフォルトシェルの変更"
echo ""

# zshがインストールされているかチェック
echo "🔍 [1/3] zsh のインストール確認..."
if ! command -v zsh &> /dev/null; then
    echo "❌ zsh がインストールされていません。"
    echo "🤖 自動インストールを開始します..."
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        if command -v brew &> /dev/null; then
            echo "📦 zsh をインストールしています..."
            brew install zsh
            echo "✅ zsh のインストールが完了しました。"
        else
            echo "❌ エラー: Homebrew がインストールされていません。"
            echo "   Homebrew をインストールしてから再度実行してください。"
            exit 1
        fi
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        if command -v apt &> /dev/null; then
            echo "📦 zsh をインストールしています..."
            sudo apt update && sudo apt install -y zsh
            echo "✅ zsh のインストールが完了しました。"
        else
            echo "❌ エラー: apt が利用できません。"
            echo "   手動で zsh をインストールしてください。"
            exit 1
        fi
    else
        echo "❌ サポートされていないOS: $OSTYPE"
        echo "   手動で zsh をインストールしてください。"
        exit 1
    fi
else
    echo "✅ zsh は既にインストールされています。"
fi
echo ""

# 必要なディレクトリを作成
echo "🔍 [2/3] 設定ファイルのシンボリンク作成..."
echo "📁 必要なディレクトリを作成しています..."
mkdir -p "$HOME/.zsh.d"

# 設定ファイルをシンボリックリンクで作成
echo "🔗 設定ファイルをシンボリックリンクで作成しています..."
ln -sf "$ZSH_CONFIG_DIR/.zshrc" "$HOME/.zshrc"
if [ -d "$ZSH_CONFIG_DIR/.zsh.d" ]; then
    for file in "$ZSH_CONFIG_DIR/.zsh.d/"*; do
        if [ -f "$file" ]; then
            ln -sf "$file" "$HOME/.zsh.d/$(basename "$file")"
        fi
    done
fi

# デフォルトシェルをzshに変更
echo "🔍 [3/3] デフォルトシェルの変更確認..."
echo "🤖 デフォルトシェルを自動でzshに変更します。"

if [ "$SHELL" != "$(which zsh)" ]; then
    echo "🔧 デフォルトシェルをzshに変更しています..."
    chsh -s $(which zsh)
    echo "✅ 変更完了！新しいターミナルセッションで有効になります。"
else
    echo "✅ 既にzshがデフォルトシェルに設定されています。"
fi
echo ""

echo "========================================"
echo "🎉 セットアップが完了しました！"
echo "========================================"
echo ""
echo "📋 完了した項目:"
echo "  ✅ zsh のインストール確認"
echo "  ✅ 設定ファイルのシンボリンク作成"
echo "  ✅ デフォルトシェルの変更"
echo ""
echo "🚀 次のステップ:"
echo "  新しいターミナルセッションを開くか、以下のコマンドを実行してください："
echo "  $ source ~/.zshrc"
echo ""