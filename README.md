# マイメモ（Phase B：Supabase + Cloudflare Pages / GitHub Pages 版）

LINE感覚でテキスト・音声・写真・OCRメモを記録し、ワンタップで日報を作成できるPWAアプリです。

## 同梱ファイル
- `index.html` : アプリ本体（チャットUI・音声文字起こし・写真/OCR・一括検索・日報・削除・設定画面）
- `manifest.json` : PWA設定（ホーム画面アイコン・フルスクリーン起動）
- `sw.js` : PWA用 Service Worker
- `icons/` : アプリアイコン一式（`icon-192.png`, `icon-512.png`, `apple-touch-icon.png`）
- `supabase/setup.sql` : Supabaseのテーブル（`memos`, `reports`）と画像ストレージ（`memo-images`）を一括作成するSQL

## セットアップ手順（5分で完了）

### 1. Supabase の準備
1. [Supabase](https://supabase.com/) で新規プロジェクトを作成する。
2. 左メニューの **「SQL Editor」** を開き、`supabase/setup.sql` の中身を貼り付けて **「Run」** を押す。
3. 左メニューの **「Project Settings」→「API」** を開き、以下の2つを控える。
   - **Project URL**（`https://xxxx.supabase.co`）
   - **anon public key**（`eyJhbG...`）

### 2. アプリの公開（GitHub Pages または Cloudflare Pages）
- このフォルダの中身（`index.html`, `manifest.json`, `sw.js`, `icons/`）をそのままリポジトリにアップロードして公開します。
- **※APIキーはコード内に書かず、アプリ画面の「⚙️設定」から端末（localStorage）に保存する仕組みなので、GitHubのパブリックリポジトリに置いても安全です。**

### 3. iPhoneへのインストールと初期設定
1. iPhoneの **Safari** で公開URLを開く。
2. 右上の **⚙️（設定）** を押し、Supabase URL・Anon Key・Gemini API Key を入力して「保存して接続」を押す。
3. Safari下部の「共有」→ **「ホーム画面に追加」** をタップすると、オリジナルアイコンでアプリ化されます。

## Phase A（スプレッドシート）からのデータ移行方法
1. スプレッドシートの `memos` シートを **「ファイル」→「ダウンロード」→「カンマ区切り形式（.csv）」** で保存する。
2. Supabase の **「Table Editor」→ `memos` テーブル →「Insert」→「Import data from CSV」** からそのまま取り込めます（カラム名が完全一致しているため変換不要です）。
