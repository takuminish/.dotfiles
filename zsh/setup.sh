#!/bin/bash

###########################################
#
# zsh設定セットアップスクリプト
#
#############################################

set -e

# 非対話モードの設定
NON_INTERACTIVE="${NON_INTERACTIVE:-false}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CONFIG_DIR="$SCRIPT_DIR"
HOME_DIR="$HOME"

echo "========================================"
echo "🔧 zsh設定セットアップ"
echo "========================================"
echo ""
echo "📋 セットアップ項目:"
echo "  □ zsh のインストール確認"
echo "  □ 設定ファイルのシンボリンク作成"
echo "  □ eza のインストール確認"
echo "  □ fzf のインストール確認"
echo "  □ デフォルトシェルの変更"
echo ""

# zshがインストールされているかチェック
echo "🔍 [1/5] zsh のインストール確認..."
if ! command -v zsh &> /dev/null; then
    echo "❌ zsh がインストールされていません。"
    
    if [[ "$NON_INTERACTIVE" == "true" ]]; then
        echo "🤖 非対話モードのため、zsh を自動インストールします。"
        auto_install=true
    else
        echo ""
        read -p "📦 zsh をインストールしますか？ (y/N): " -n 1 -r
        echo
        auto_install=false
    fi
    
    if [[ "$auto_install" == "true" ]] || [[ $REPLY =~ ^[Yy]$ ]]; then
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
        echo "⏭️  zsh のインストールがキャンセルされました。"
        echo "❌ zsh は必須のため、セットアップを終了します。"
        echo "   手動でインストールしてから再度実行してください:"
        echo "     macOS: brew install zsh"
        echo "     Ubuntu: sudo apt install zsh"
        exit 1
    fi
else
    echo "✅ zsh は既にインストールされています。"
fi
echo ""

# 必要なディレクトリを作成
echo "🔍 [2/5] 設定ファイルのシンボリンク作成..."
echo "📁 必要なディレクトリを作成しています..."
mkdir -p "$HOME_DIR/.zsh.d"

# 設定ファイルをシンボリックリンクで作成
echo "🔗 設定ファイルをシンボリックリンクで作成しています..."
ln -sf "$ZSH_CONFIG_DIR/.zshrc" "$HOME_DIR/.zshrc"
if [ -d "$ZSH_CONFIG_DIR/.zsh.d" ]; then
    for file in "$ZSH_CONFIG_DIR/.zsh.d/"*; do
        if [ -f "$file" ]; then
            ln -sf "$file" "$HOME_DIR/.zsh.d/$(basename "$file")"
        fi
    done
fi

# plugins.zshファイルが存在しない場合は空ファイルを作成
if [ ! -f "$HOME_DIR/.zsh.d/plugins.zsh" ]; then
    echo "# プラグイン設定" > "$HOME_DIR/.zsh.d/plugins.zsh"
    echo "📝 plugins.zshファイルを作成しました。"
fi
echo "✅ 設定ファイルのシンボリンク作成が完了しました。"
echo ""

# eza (ls の代替コマンド)
echo "🔍 [3/5] eza のインストール確認..."
if ! command -v eza &> /dev/null; then
    echo "❌ eza がインストールされていません。"
    
    if [[ "$NON_INTERACTIVE" == "true" ]]; then
        echo "🤖 非対話モードのため、eza を自動インストールします。"
        auto_install=true
    else
        echo ""
        read -p "📦 eza (ls の代替コマンド) をインストールしますか？ (y/N): " -n 1 -r
        echo
        auto_install=false
    fi
    
    if [[ "$auto_install" == "true" ]] || [[ $REPLY =~ ^[Yy]$ ]]; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            if command -v brew &> /dev/null; then
                echo "📦 eza をインストールしています..."
                brew install eza
                echo "✅ eza のインストールが完了しました。"
            else
                echo "❌ エラー: Homebrew がインストールされていません。"
                echo "   Homebrew をインストールしてから再度実行してください。"
            fi
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            if command -v apt &> /dev/null; then
                echo "📦 eza をインストールしています..."
                sudo apt update && sudo apt install -y eza
                echo "✅ eza のインストールが完了しました。"
            else
                echo "❌ エラー: apt が利用できません。"
                echo "   手動で eza をインストールしてください。"
            fi
        else
            echo "❌ サポートされていないOS: $OSTYPE"
            echo "   手動で eza をインストールしてください。"
        fi
    else
        echo "⏭️  eza のインストールをスキップしました。"
        echo "   後でインストールする場合:"
        echo "     macOS: brew install eza"
        echo "     Ubuntu: sudo apt install eza"
    fi
else
    echo "✅ eza は既にインストールされています。"
fi
echo ""

# fzf (ファジー検索)
echo "🔍 [4/5] fzf のインストール確認..."
if ! command -v fzf &> /dev/null; then
    echo "❌ fzf がインストールされていません。"
    
    if [[ "$NON_INTERACTIVE" == "true" ]]; then
        echo "🤖 非対話モードのため、fzf を自動インストールします。"
        auto_install=true
    else
        echo ""
        read -p "📦 fzf (ファジー検索) をインストールしますか？ (y/N): " -n 1 -r
        echo
        auto_install=false
    fi
    
    if [[ "$auto_install" == "true" ]] || [[ $REPLY =~ ^[Yy]$ ]]; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            if command -v brew &> /dev/null; then
                echo "📦 fzf をインストールしています..."
                brew install fzf
                echo "✅ fzf のインストールが完了しました。"
            else
                echo "❌ エラー: Homebrew がインストールされていません。"
                echo "   Homebrew をインストールしてから再度実行してください。"
            fi
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            if command -v apt &> /dev/null; then
                echo "📦 fzf をインストールしています..."
                sudo apt update && sudo apt install -y fzf
                echo "✅ fzf のインストールが完了しました。"
            else
                echo "❌ エラー: apt が利用できません。"
                echo "   手動で fzf をインストールしてください。"
            fi
        else
            echo "❌ サポートされていないOS: $OSTYPE"
            echo "   手動で fzf をインストールしてください。"
        fi
    else
        echo "⏭️  fzf のインストールをスキップしました。"
        echo "   後でインストールする場合:"
        echo "     macOS: brew install fzf"
        echo "     Ubuntu: sudo apt install fzf"
    fi
else
    echo "✅ fzf は既にインストールされています。"
fi
echo ""

# デフォルトシェルをzshに変更するかの確認
echo "🔍 [5/5] デフォルトシェルの変更確認..."
if [[ "$NON_INTERACTIVE" == "true" ]]; then
    echo "🤖 非対話モードのため、デフォルトシェルを自動でzshに変更します。"
    auto_change_shell=true
else
    echo ""
    read -p "🔧 デフォルトシェルをzshに変更しますか？ (y/N): " -n 1 -r
    echo
    auto_change_shell=false
fi

if [[ "$auto_change_shell" == "true" ]] || [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ "$SHELL" != "$(which zsh)" ]; then
        echo "🔧 デフォルトシェルをzshに変更しています..."
        chsh -s $(which zsh)
        echo "✅ 変更完了！新しいターミナルセッションで有効になります。"
    else
        echo "✅ 既にzshがデフォルトシェルに設定されています。"
    fi
else
    echo "⏭️  デフォルトシェルの変更をスキップしました。"
fi
echo ""

echo "========================================"
echo "🎉 セットアップが完了しました！"
echo "========================================"
echo ""
echo "🚀 次のステップ:"
echo "  新しいターミナルセッションを開くか、以下のコマンドを実行してください："
echo "  $ source ~/.zshrc"
echo ""