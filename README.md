# お問い合わせチャットボット（公開デモ）

架空の制度「ひかり野市 デジタル化応援補助金（デモ）」で、お問い合わせチャットボットの動きを試せるデモです。実在の制度・自治体ではありません。

- デモ：https://yu-fukui.github.io/chatbot-demo/
- 管理者ページ（資料・FAQ の入れ替え）：https://yu-fukui.github.io/chatbot-demo/admin/

## つくり

- `w.js`：ページに1行で埋め込む小窓
- `bots/demo.json`：設定と FAQ（AI につながらないときの答え）
- `bots/demo.*.txt`：架空の募集要項・取り扱い（管理者ページで上げた版があれば、そちらを使う）
- `admin/`：管理者ページ。PDF・Word・テキスト・Excel をブラウザの中で文章にして、Supabase に保存する
- `supabase/functions/chat-demo/`：AI で答える Edge Function（質問の中身は記録しない。1日の回数と連打に上限）
- `supabase/migrations/`：使う表（回数・資料・管理者）
- `scripts/set-project.sh`：つなぐ Supabase のプロジェクトをページに入れる

API キーはページにもこのリポジトリにも置かない（Supabase の Secrets に入れる）。

Supabase のプロジェクトにつなぐ手順は [SETUP.md](SETUP.md)。
