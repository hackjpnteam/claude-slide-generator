#!/bin/bash

echo "🎯 スライド生成スキル インストーラー"
echo "=================================="

# Claude Codeスキルディレクトリの確認・作成
SKILLS_DIR="$HOME/.claude/skills"
echo "📁 スキルディレクトリをチェック中: $SKILLS_DIR"

if [ ! -d "$SKILLS_DIR" ]; then
    echo "📂 スキルディレクトリを作成しています..."
    mkdir -p "$SKILLS_DIR"
fi

# スキルのコピー
echo "📋 スキルファイルをコピー中..."
cp -r . "$SKILLS_DIR/slide-generator"

echo ""
echo "✅ インストール完了！"
echo ""
echo "🎨 次の手順でカスタマイズしてください："
echo "1. 会社名を設定:"
echo "   cd ~/.claude/skills/slide-generator"
echo "   sed -i 's/{{COMPANY_NAME}}/YourCompanyName/g' SKILL.md"
echo ""
echo "2. カラーパレットを編集:"
echo "   エディタでSKILL.mdを開いて --brand-* 変数を変更"
echo ""
echo "3. スキル名を変更（オプション）:"
echo "   mv ~/.claude/skills/slide-generator ~/.claude/skills/slide"
echo ""
echo "🚀 使用方法:"
echo "   Claude Codeで /slide-generator [内容] を実行"
echo ""
echo "📖 詳細な使い方は README.md をご覧ください"