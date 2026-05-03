---
name: slide-generator
description: >
  プロ仕様のReveal.jsスライドを自動生成。
  ユーザーが内容を伝えるだけで、統一されたブランドデザインのHTML営業資料を作成し、
  Vercelにデプロイする。「/slide-generator」「スライド作成」「プレゼン作成」で起動。
---

# スライド生成スキル（汎用版）

## 🎯 概要
ユーザーから提供された内容（テキスト、URL、PDF等）をブランドデザインのReveal.jsプレゼンテーションに変換する汎用スキルです。

## ⚙️ ブランドカスタマイズ
使用前に以下をカスタマイズしてください：

### 1. 会社名の設定
- `{{COMPANY_NAME}}` → 実際の会社名に置換
- CSSクラス `.company-logo` のテキストを変更

### 2. カラーパレットの設定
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

## 📋 重要: 文章・画像の表示ルール
- **文章が途中で改行されることは絶対に禁止。** 1行に収まらない場合は文章を短くすること。
- **文章がスライドからはみ出すことは絶対に禁止。** overflow: hidden で見切れるのはNG。
- 長い文章は短く簡潔に書き直す。無理に1行に詰め込まず、情報を削って収める。
- **画像の縦横比（アスペクト比）は絶対に変えてはならない。**
- 画像配置時は必ず `object-fit: contain` を使用し、`max-width` と `max-height` で制約する。

## 🔄 ワークフロー

1. **内容の取得**: ユーザーが提供するテキスト、URL（Google Slides等）、またはPDFからスライド内容を読み取る
2. **構成設計**: 内容を最適なスライド構成に整理（10-16枚程度）
3. **HTML生成**: ブランドデザインシステムに準拠したReveal.js HTMLファイルを生成
4. **保存先**: 新しい一時ディレクトリ `/tmp/slide-{filename}/` にHTMLファイルとして保存
5. **デプロイ**: 一時ディレクトリから `vercel --yes --prod` でデプロイ（新規Vercelプロジェクトとして作成される）
6. **URL共有**: Vercelが返す新しいURLを返す

## ⚠️ 絶対禁止事項（デプロイ）

- **既存のVercelプロジェクトに上書きデプロイは絶対にしない**
- **`.vercel` フォルダが存在するディレクトリからデプロイしない**（既存プロジェクトにリンクされてるため上書きになる）
- **毎回必ず新規ディレクトリ・新規Vercelプロジェクトとしてデプロイする**
- 過去に公開したURLが404になることは絶対に許されない

## 🎨 デザインシステム仕様

### Reveal.js 設定
```javascript
Reveal.initialize({
  hash: true,
  slideNumber: 'c/t',
  transition: 'fade',
  transitionSpeed: 'fast',
  width: 1280,
  height: 720,
  margin: 0.04,
  center: true,
  controls: true,
  progress: true,
  keyboard: true,
  touch: true,
});
```

### 必須CDN
```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/reveal.js@4.6.1/dist/reveal.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/reveal.js@4.6.1/dist/theme/white.min.css">
<script src="https://cdn.jsdelivr.net/npm/reveal.js@4.6.1/dist/reveal.min.js"></script>
```

### フォント
```css
@import url('https://fonts.googleapis.com/css2?family=Assistant:wght@300;400;600;700;800&family=Noto+Sans+JP:wght@300;400;500;700;900&display=swap');
```

### カラーパレット（CSS変数）
```css
:root {
  --black: #1a1a1a;
  --white: #ffffff;
  --gray-50: #fafafa;
  --gray-100: #f5f5f5;
  --gray-200: #e8e8e8;
  --gray-300: #d4d4d4;
  --gray-400: #999999;
  --gray-600: #666666;
  --gray-800: #333333;
  --brand-primary: #4285F4;
  --brand-secondary: #34A853;
  --brand-accent1: #F4B400;
  --brand-accent2: #EA6B5D;
  --brand-accent3: #9B72CB;
  --brand-accent4: #F09937;
  --danger: #E53935;
}
```

### 完全CSS定義（すべてのスライドに含めること）
```css
/* ========== Base ========== */
.reveal {
  font-family: 'Noto Sans JP', 'Assistant', -apple-system, sans-serif;
  font-size: 22px;
  color: var(--black);
  font-weight: 400;
}
.reveal .slides { text-align: center; }
.reveal .slides section {
  padding: 52px 72px;
  height: 100%;
  box-sizing: border-box;
  display: flex !important;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  overflow: hidden;
  background: var(--white);
}
.reveal .slides section.dark {
  background: var(--black);
  color: var(--white);
}
.reveal .slides section.soft {
  background: var(--gray-100);
}

/* ========== Typography ========== */
.reveal h1, .reveal h2, .reveal h3 {
  font-family: 'Noto Sans JP', sans-serif;
  font-weight: 900;
  text-transform: none;
  letter-spacing: -0.02em;
  color: var(--black);
  margin: 0 0 12px;
  width: 100%;
}
.dark h1, .dark h2, .dark h3 { color: var(--white) !important; }
.reveal h1 { font-size: 2.6em; line-height: 1.15; }
.reveal h2 { font-size: 1.55em; line-height: 1.3; }
.reveal h3 { font-size: 1.0em; color: var(--gray-600); font-weight: 700; }
.reveal p { line-height: 1.7; margin: 0; }

.bold { font-weight: 900 !important; }
.medium { font-weight: 700 !important; }
.small { font-size: 0.72em; color: var(--gray-600); }
.dark .small { color: rgba(255,255,255,0.4); }
.muted { color: var(--gray-400); }
.text-left { text-align: left !important; }

.c-primary { color: var(--brand-primary) !important; }
.c-secondary { color: var(--brand-secondary) !important; }
.c-accent1 { color: var(--brand-accent1) !important; }
.c-accent2 { color: var(--brand-accent2) !important; }
.c-accent3 { color: var(--brand-accent3) !important; }
.c-accent4 { color: var(--brand-accent4) !important; }
.c-danger { color: var(--danger) !important; }

/* ========== Brand Elements ========== */
.dot-divider {
  display: flex;
  gap: 8px;
  justify-content: center;
  margin: 16px 0;
}
.dot-divider span { width: 8px; height: 8px; border-radius: 50%; }
.dot-divider .d1 { background: var(--brand-secondary); }
.dot-divider .d2 { background: var(--brand-primary); }
.dot-divider .d3 { background: var(--brand-accent1); }
.dot-divider .d4 { background: var(--brand-accent2); }
.dot-divider .d5 { background: var(--brand-accent3); }
.dot-divider .d6 { background: var(--brand-accent4); }

.label-tag {
  display: inline-block;
  font-family: 'Assistant', sans-serif;
  font-weight: 800;
  font-size: 0.5em;
  letter-spacing: 0.14em;
  text-transform: uppercase;
  padding: 4px 14px;
  margin-bottom: 14px;
  background: var(--black);
  color: var(--white);
}
.dark .label-tag { background: var(--white); color: var(--black); }
.label-tag.primary { background: var(--brand-primary); color: var(--white); }
.label-tag.secondary { background: var(--brand-secondary); color: var(--white); }
.label-tag.accent1 { background: var(--brand-accent1); color: var(--black); }
.label-tag.accent2 { background: var(--brand-accent2); color: var(--white); }
.label-tag.accent3 { background: var(--brand-accent3); color: var(--white); }
.label-tag.accent4 { background: var(--brand-accent4); color: var(--white); }

.accent-bar-top { position: relative; }
.accent-bar-top::before {
  content: '';
  position: absolute;
  top: 0; left: 0; right: 0;
  height: 4px;
  background: linear-gradient(90deg, var(--brand-secondary), var(--brand-primary), var(--brand-accent3), var(--brand-accent2), var(--brand-accent1), var(--brand-accent4));
}

/* ========== Layout ========== */
.grid-2 {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 18px;
  margin: 16px 0;
  width: 100%;
  max-width: 880px;
}
.grid-3 {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  gap: 14px;
  margin: 16px 0;
  width: 100%;
  max-width: 900px;
}
.grid-4 {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr 1fr;
  gap: 14px;
  margin: 16px 0;
  width: 100%;
  max-width: 880px;
}
.grid-5 {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 10px;
  margin: 16px 0;
  width: 100%;
  max-width: 900px;
}

/* ========== Cards ========== */
.card-dark {
  background: var(--black);
  color: var(--white);
  padding: 22px;
  text-align: center;
  box-sizing: border-box;
}
.card-brand {
  background: var(--black);
  color: var(--white);
  padding: 22px;
  text-align: center;
  box-sizing: border-box;
  position: relative;
  overflow: hidden;
}
.card-brand::after {
  content: '';
  position: absolute;
  bottom: 0; left: 0; right: 0;
  height: 3px;
}
.card-brand.cb-primary::after { background: var(--brand-primary); }
.card-brand.cb-secondary::after { background: var(--brand-secondary); }
.card-brand.cb-accent1::after { background: var(--brand-accent1); }
.card-brand.cb-accent2::after { background: var(--brand-accent2); }
.card-brand.cb-accent3::after { background: var(--brand-accent3); }
.card-brand.cb-accent4::after { background: var(--brand-accent4); }

.card-number {
  font-size: 2em;
  font-weight: 900;
  line-height: 1;
  margin-bottom: 6px;
}
.card-label {
  font-size: 0.65em;
  color: rgba(255,255,255,0.45);
  margin-top: 6px;
  line-height: 1.3;
}

/* ========== Boxes ========== */
.box-border {
  border: 2px solid var(--black);
  padding: 20px 24px;
  width: 100%;
  max-width: 780px;
  box-sizing: border-box;
  margin: 14px 0;
}
.dark .box-border { border-color: rgba(255,255,255,0.2); }

.box-fill {
  background: var(--gray-100);
  padding: 20px 24px;
  width: 100%;
  max-width: 780px;
  box-sizing: border-box;
  margin: 14px 0;
}
.dark .box-fill { background: rgba(255,255,255,0.06); }

/* ========== Steps ========== */
.step-row {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  margin: 14px 0;
  text-align: left;
  width: 100%;
  max-width: 720px;
}
.step-dot {
  width: 36px;
  height: 36px;
  min-width: 36px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 900;
  font-size: 0.8em;
  flex-shrink: 0;
  color: var(--white);
  background: var(--black);
  margin-top: 2px;
}
.step-dot.primary { background: var(--brand-primary); }
.step-dot.secondary { background: var(--brand-secondary); }
.step-dot.accent1 { background: var(--brand-accent1); color: var(--black); }
.step-dot.accent2 { background: var(--brand-accent2); }
.step-dot.accent3 { background: var(--brand-accent3); }
.step-dot.accent4 { background: var(--brand-accent4); }

.step-dot-sm {
  width: 22px; height: 22px; min-width: 22px;
  display: flex; align-items: center; justify-content: center;
  font-weight: 900; font-size: 0.6em; flex-shrink: 0;
  color: var(--white);
}

/* ========== Table ========== */
.cmp-table {
  width: 100%;
  max-width: 840px;
  border-collapse: collapse;
  margin: 14px auto;
  font-size: 0.75em;
}
.cmp-table th {
  background: var(--black);
  color: var(--white);
  padding: 10px 14px;
  font-weight: 700;
  text-align: left;
  white-space: nowrap;
}
.cmp-table td {
  padding: 9px 14px;
  border-bottom: 1px solid var(--gray-200);
  text-align: left;
  white-space: nowrap;
}
.cmp-table .winner {
  background: rgba(66, 133, 244, 0.06);
  font-weight: 700;
}
.dark .cmp-table td { border-bottom-color: rgba(255,255,255,0.08); }

/* ========== Lists ========== */
ul.lst {
  list-style: none;
  padding: 0;
  margin: 0;
  text-align: left;
}
ul.lst li {
  padding: 5px 0 5px 22px;
  position: relative;
  line-height: 1.6;
  font-size: 0.82em;
}
ul.lst li::before {
  content: '';
  position: absolute;
  left: 0;
  top: 12px;
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: var(--gray-400);
}
.lst-positive li::before { background: var(--brand-secondary); }
.lst-primary li::before { background: var(--brand-primary); }
.lst-accent2 li::before { background: var(--brand-accent2); }

/* ========== Compare ========== */
.compare-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 18px;
  width: 100%;
  max-width: 840px;
  margin: 14px 0;
}
.compare-a {
  border: 1px solid var(--gray-200);
  padding: 22px;
  text-align: left;
  box-sizing: border-box;
}
.compare-b {
  border: 2px solid var(--black);
  padding: 22px;
  text-align: left;
  box-sizing: border-box;
  position: relative;
}
.compare-b::before {
  content: '';
  position: absolute;
  top: 0; left: 0; right: 0;
  height: 3px;
  background: var(--brand-primary);
}

/* ========== Badge ========== */
.badge {
  display: inline-block;
  padding: 2px 8px;
  font-size: 0.75em;
  font-weight: 800;
  border-radius: 2px;
  white-space: nowrap;
}
.badge-secondary { background: var(--brand-secondary); color: #fff; }
.badge-primary { background: var(--brand-primary); color: #fff; }
.badge-accent2 { background: var(--brand-accent2); color: #fff; }
.badge-accent1 { background: var(--brand-accent1); color: var(--black); }
.badge-accent4 { background: var(--brand-accent4); color: #fff; }
.badge-gray { background: var(--gray-200); color: var(--gray-800); }

/* ========== Company Logo (CUSTOMIZE THIS) ========== */
.company-logo {
  font-family: 'Assistant', sans-serif;
  font-weight: 800;
  letter-spacing: 0.08em;
  display: inline-block;
}
.company-logo.logo-lg { font-size: 3.2em; }
.company-logo.logo-md { font-size: 2em; }
.company-logo.logo-sm { font-size: 1.2em; }
.dark .company-logo { color: var(--white); }
.company-logo { color: var(--black); }

/* ========== Controls ========== */
.reveal .slide-number {
  font-family: 'Assistant', sans-serif;
  font-size: 11px;
  color: var(--gray-400);
  right: 16px;
  bottom: 12px;
}
.reveal .progress span { background: var(--brand-primary); }
.reveal .controls { color: var(--gray-400); }

/* ========== Helpers ========== */
.sub { font-size: 0.75em; color: var(--gray-600); margin-top: 4px; }
.dark .sub { color: rgba(255,255,255,0.45); }
.spacer-8 { height: 8px; }
.spacer-12 { height: 12px; }
.spacer-16 { height: 16px; }

/* KPI row for dark slides */
.kpi-row {
  display: flex;
  gap: 20px;
  justify-content: center;
  align-items: baseline;
  margin: 8px 0;
}
.kpi-item { text-align: center; }
.kpi-val { font-size: 1.4em; font-weight: 900; }
.kpi-lbl { font-size: 0.6em; color: rgba(255,255,255,0.4); margin-top: 4px; }

/* ========== Screenshot Styles ========== */
.ss-frame {
  max-width: 100%; max-height: 420px; object-fit: contain;
  border-radius: 6px; box-shadow: 0 8px 32px rgba(0,0,0,0.18);
  border: 1px solid rgba(255,255,255,0.08);
}
.ss-frame-light {
  max-width: 100%; max-height: 420px; object-fit: contain;
  border-radius: 6px; box-shadow: 0 8px 32px rgba(0,0,0,0.10);
  border: 1px solid var(--gray-200);
}
.ss-split {
  display: grid; grid-template-columns: 1fr 1fr; gap: 14px;
  width: 100%; max-width: 920px; margin: 12px 0; align-items: start;
}
.ss-split img {
  max-width: 100%; max-height: 340px; object-fit: contain;
  border-radius: 6px; box-shadow: 0 6px 24px rgba(0,0,0,0.12);
  border: 1px solid var(--gray-200);
}
.page-info {
  display: flex; align-items: center; gap: 12px;
  margin-bottom: 12px; justify-content: center;
}
.page-info .page-url {
  font-family: 'Assistant', monospace; font-size: 0.65em;
  background: var(--gray-100); padding: 3px 10px;
  border-radius: 4px; color: var(--gray-600);
}
.dark .page-info .page-url {
  background: rgba(255,255,255,0.08); color: rgba(255,255,255,0.5);
}
.feature-chips {
  display: flex; gap: 6px; justify-content: center;
  flex-wrap: wrap; margin-top: 10px;
}
.feature-chips span {
  font-size: 0.6em; padding: 3px 10px; border-radius: 3px; font-weight: 700;
}
```

### スライド背景の交互パターン（必須ルール）
スライドは必ず以下の順序で背景を交互にする:
1. **dark** (タイトル) - `class="dark accent-bar-top"`
2. **white** (通常) - クラスなし
3. **dark** - `class="dark"`
4. **white** or **soft** - `class="soft"`
5. 以降、dark / white / soft を交互に繰り返す

**絶対に同じ背景が2枚連続しないこと。**

### 必須ブランド要素

#### タイトルスライド（最初のスライド）
```html
<section class="dark accent-bar-top">
  <div class="company-logo logo-lg" style="margin-bottom: 32px;">{{COMPANY_NAME}}</div>
  <h1 style="font-size: 2.1em; margin-bottom: 6px;">タイトル <span style="color: var(--brand-accent1);">強調部分</span></h1>
  <div class="dot-divider">
    <span class="d1"></span><span class="d2"></span><span class="d3"></span>
    <span class="d4"></span><span class="d5"></span><span class="d6"></span>
  </div>
  <p style="font-size: 0.9em; color: rgba(255,255,255,0.55); margin-top: 4px;">クライアント名 様</p>
  <p style="font-size: 0.65em; color: rgba(255,255,255,0.3); margin-top: 16px;">2026.05.03</p>
</section>
```

#### 最終スライド（まとめ or Contact）
```html
<section class="dark accent-bar-top">
  <div class="company-logo logo-md" style="margin-bottom: 28px;">{{COMPANY_NAME}}</div>
  <h2>まとめ / Thank You</h2>
  <div class="dot-divider" style="margin: 12px 0 20px;">
    <span class="d1"></span><span class="d2"></span><span class="d3"></span>
    <span class="d4"></span><span class="d5"></span><span class="d6"></span>
  </div>
  <!-- 内容 -->
</section>
```

#### フッターロゴ（body閉じタグ前に必須）
```html
<div id="footer-logo" style="position: fixed; bottom: 14px; right: 20px; z-index: 30; pointer-events: none;">
  <span id="footer-logo-text" style="font-family: 'Assistant', sans-serif; font-weight: 800; font-size: 14px; letter-spacing: 0.08em; opacity: 0.15; color: var(--black);">{{COMPANY_NAME}}</span>
</div>
```

#### ダークスライド切替スクリプト（必須）
```javascript
function updateFooterLogo() {
  var slide = Reveal.getCurrentSlide();
  var text = document.getElementById('footer-logo-text');
  if (slide && slide.classList.contains('dark')) {
    text.style.color = '#ffffff';
  } else {
    text.style.color = '#1a1a1a';
  }
}
Reveal.on('slidechanged', updateFooterLogo);
Reveal.on('ready', updateFooterLogo);
```

### 各スライドの基本パターン（label-tag + h2 + sub + コンテンツ）
```html
<section>
  <div class="label-tag primary">SECTION NAME</div>
  <h2 style="font-size: 1.3em; margin-bottom: 4px;">見出し</h2>
  <p class="sub" style="margin-bottom: 16px;">サブテキスト</p>
  <!-- コンテンツ -->
</section>
```

### コンポーネント使い分けガイド

| 内容タイプ | 使うコンポーネント |
|---|---|
| KPI・数値ハイライト | `card-brand` + `card-number` + `card-label` (grid-3 or grid-4) |
| Before/After比較 | `compare-grid` + `compare-a` / `compare-b` |
| 手順・ステップ | `step-row` + `step-dot` (色を変える) |
| データ表 | `cmp-table` + `winner` クラス + `badge` |
| 箇条書き | `ul.lst` + `lst-positive` / `lst-primary` / `lst-accent2` |
| 強調ボックス | `box-border` or `box-fill` + `text-left` |
| カード並び | `card-brand` + `cb-{color}` (grid-2〜grid-5) |
| 提案の概要5つ | `grid-5` + `card-brand` + 番号 |

### label-tagの色ルール
- 黒タグ（デフォルト）: AGENDA, SCHEDULE, LANDING PAGES など汎用
- `primary`: 提案系 (PROPOSAL, SUPPORT)
- `secondary`: ポジティブ (STRENGTHS, POSITIONING, SOLUTION)
- `accent2`: 問題系 (PROBLEM, FAILURE)
- `accent3`: 運用系 (OPERATIONS, PILLAR)
- `accent1`: 実績・成果系 (PERFORMANCE, EXPECTED RESULTS, GROWTH) ※darkスライドで使用
- `accent4`: アクション系 (ACTION, CREATIVE)

### 6色の使い分け
- **Primary**: メイン提案色、信頼、データ
- **Secondary**: ポジティブ結果、改善、成功
- **Accent1**: 注目・強調、darkスライドのアクセント
- **Accent2**: 問題提起、課題、注意
- **Accent3**: 運用・プロセス、差別化
- **Accent4**: アクション、CTA、クリエイティブ

## 📸 スクリーンショット自動撮影（開発成果物スライドの場合）

開発成果物のスライドを作成する際は、**必要に応じて全ページのスクリーンショットを撮影してスライドに含める**こと。

### 撮影手順

1. dev serverが起動していることを確認（`lsof -i :{port} | grep LISTEN`）
2. `mkdir -p /tmp/slide-{filename}/screenshots`
3. Playwrightスクリプトで全ページを撮影
4. スクリプトを `node /tmp/take-screenshots.js` で実行

### スクショスライドの構成パターン
```html
<!-- 単一スクショ（darkスライド） -->
<section class="dark">
  <div class="label-tag accent1">PAGE 01</div>
  <h2 style="font-size: 1.2em; margin-bottom: 4px;">ページ名</h2>
  <div class="page-info">
    <span class="page-url">/path</span>
    <span class="badge badge-secondary">MVP 必須</span>
  </div>
  <img src="screenshots/01-name.png" class="ss-frame" alt="説明">
  <div class="feature-chips">
    <span style="background: rgba(66,133,244,0.2); color: #fff;">機能1</span>
    <span style="background: rgba(52,168,83,0.2); color: #fff;">機能2</span>
  </div>
</section>
```

## 🚀 デプロイ手順

1. 一時ディレクトリを作成: `mkdir -p /tmp/slide-{filename}`
2. スクショが必要な場合: `mkdir -p /tmp/slide-{filename}/screenshots` → Playwrightで撮影
3. HTMLファイルを `/tmp/slide-{filename}/index.html` に保存
4. `cd /tmp/slide-{filename} && vercel --yes --prod` でデプロイ（新規プロジェクト名が自動生成される）
5. Vercelが返すURLをユーザーに共有

**絶対禁止**: 既に `.vercel` フォルダがあるディレクトリからデプロイしないこと。過去のスライドURLが全て404になる。