# 🎯 スライド生成スキル（汎用版）

プロ仕様のReveal.jsスライドを自動生成するClaude Codeスキルです。

## 🚀 インストール

### 1. スキルファイルを設置
```bash
# Claude Codeスキルディレクトリに配置
mkdir -p ~/.claude/skills/
cp -r slide-generator ~/.claude/skills/
```

### 2. スキル名の変更（オプション）
好みに応じてスキル名を変更できます：
```bash
cd ~/.claude/skills/
mv slide-generator slide  # /slide で呼び出し可能
```

## ⚙️ ブランドカスタマイズ（必須）

### Step 1: 会社名の設定
`SKILL.md` 内の `{{COMPANY_NAME}}` を実際の会社名に置換：
```bash
cd ~/.claude/skills/slide-generator
sed -i 's/{{COMPANY_NAME}}/YourCompany/g' SKILL.md
```

### Step 2: カラーパレットの設定
SKILL.md内のCSS変数を編集：
```css
:root {
  --brand-primary: #4285F4;    /* メインカラー */
  --brand-secondary: #34A853;  /* セカンダリカラー */
  --brand-accent1: #F4B400;    /* アクセント1 */
  --brand-accent2: #EA6B5D;    /* アクセント2 */
  --brand-accent3: #9B72CB;    /* アクセント3 */
  --brand-accent4: #F09937;    /* アクセント4 */
}
```

## 📖 使用方法

### 基本的な呼び出し
```
/slide-generator プレゼンのタイトルと内容を教えてください
```

### 使用例
```
/slide-generator 新サービス提案：
- サービス概要：AIを活用した業務効率化ツール
- ターゲット：中小企業の管理部門
- 予算：月額5万円〜
- 導入期間：3ヶ月
```

## 🎨 デザインシステム

### カラークラス
- `.c-primary` - メインカラー
- `.c-secondary` - セカンダリカラー  
- `.c-accent1` - アクセント1
- `.c-accent2` - アクセント2
- `.c-accent3` - アクセント3
- `.c-accent4` - アクセント4

### レイアウト
- `.grid-2` - 2列グリッド
- `.grid-3` - 3列グリッド
- `.grid-4` - 4列グリッド
- `.grid-5` - 5列グリッド

### カード
- `.card-brand` - ブランドカード
- `.card-dark` - ダークカード
- `.badge-*` - 各種バッジ

## 📝 カスタマイズガイド

### 1. フォントの変更
```css
@import url('https://fonts.googleapis.com/css2?family=YourFont:wght@300;400;600;700;800&display=swap');

.reveal {
  font-family: 'YourFont', -apple-system, sans-serif;
}
```

### 2. 追加カラーの定義
```css
:root {
  --brand-accent5: #FF5722;  /* 追加カラー */
}

.c-accent5 { color: var(--brand-accent5) !important; }
.badge-accent5 { background: var(--brand-accent5); color: #fff; }
```

### 3. カスタムコンポーネント
```css
.custom-box {
  background: var(--brand-primary);
  color: white;
  padding: 20px;
  border-radius: 8px;
}
```

## 🔧 トラブルシューティング

### よくある問題

**Q: スキルが認識されない**
A: `~/.claude/skills/` に正しく配置されているか確認してください。

**Q: カラーが適用されない** 
A: CSS変数が正しく定義されているか、クラス名が正しいかチェックしてください。

**Q: デプロイが失敗する**
A: Vercelがインストールされているか、`.vercel`フォルダがない新規ディレクトリでデプロイしているか確認してください。

### デバッグ方法
1. Claude Codeで `/help` を実行してスキル一覧を確認
2. スキルファイルのフォーマットエラーをチェック
3. CSS構文エラーがないか確認

## 📜 ライセンス

このスキルはオープンソースです。自由にカスタマイズ・再配布が可能です。

## 🤝 コントリビューション

改善提案やバグレポートをお待ちしています！

## 🔗 関連リンク

- [Reveal.js公式ドキュメント](https://revealjs.com/)
- [Vercel デプロイガイド](https://vercel.com/docs)
- [Claude Code公式ドキュメント](https://claude.ai/code)