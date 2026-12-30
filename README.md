# お問い合わせチャットのデモ（YU Lab）

会社やお店のサイトに置く、質問に答えるチャットのデモです。会社名、市の名前、制度、金額はすべて架空です。

- お店の見本（架空のリフォーム会社）：https://yu-fukui.github.io/chatbot-demo/
- 補助金の窓口の見本（架空の補助金）：https://yu-fukui.github.io/chatbot-demo/hojokin/
- 補助金の見本の管理者ページ（資料・FAQ の入れ替え）：https://yu-fukui.github.io/chatbot-demo/admin/

## つくり

- `index.html`、`w.js`、`bots/reform.json`：お店の見本
- `hojokin/`、`hojokin-w.js`、`bots/demo.*`、`admin/`、`supabase/`：補助金の窓口の見本。つなぐ手順は [SETUP.md](SETUP.md)

質問の文は保存しません。API キーは、ページにもこのリポジトリにも置いていません（Supabase の Secrets に入れています）。

ファイルの著作権は YU Lab にあります。持ち出して使うことや、配ることはしないでください。
