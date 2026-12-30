（この手順は、補助金の窓口の見本のものです）

# 新しい Supabase プロジェクトにつなぐ手順

デモの答える仕組み・管理者ページは、Supabase のプロジェクト1つを使う。いまはまだどのプロジェクトにもつないでいない（ページの中は `__PROJECT_REF__` のまま）。つなぐ前は、小窓は FAQ だけで答え、管理者ページは「準備中」と出る。

## 1. プロジェクトを作る（代表）

- Supabase で新しいプロジェクトを作る（リージョンは Tokyo）
- 無料枠のまま使える（表は小さく、AI は1日100回まで）

## 2. 表を作る

`supabase/migrations/` の SQL を番号の順に流す（SQL Editor に貼るか、マイグレーションとして入れる）。

1. `0001_demo_chat_usage.sql`：1日の回数
2. `0002_demo_chat_docs.sql`：管理者ページから入れる資料・管理者の表

## 3. 管理者を入れる

1. Authentication → Users →「Add user」で、管理者のメールアドレスとパスワードを作る
2. SQL Editor で、そのアドレスを管理者の表に入れる（アドレスはリポジトリに書かない）

```sql
insert into public.demo_chat_admins (email) values ('管理者のメールアドレス');
```

## 4. 答える仕組みを置く

- Edge Function `chat-demo` を `supabase/functions/chat-demo/index.ts` で作る。**Verify JWT はオフ**（デモページから鍵なしで呼ぶため。呼び出し元は bots/demo.json の allowed_origins で絞っている）
- Edge Functions → Secrets に `ANTHROPIC_API_KEY` を入れる（本番とは別のキー。使える金額の上限を低くしておく）

## 5. ページをつなぐ

Settings → API の「Project ref」と「Publishable key」を使って、次を流してから push する。

```sh
scripts/set-project.sh <Project ref> <Publishable key>
```

Publishable key はブラウザに出してよい鍵。service_role の鍵や API キーはページにもリポジトリにも置かない。

## 6. 確かめる

- https://yu-fukui.github.io/chatbot-demo/hojokin/ で質問して、AI が答えるか
- https://yu-fukui.github.io/chatbot-demo/admin/ に 3 のアドレスでログインして、資料を上げて反映できるか
- 管理者ページで最初に上げるまでは、ボットはリポジトリの `bots/demo.*.txt` と `bots/demo.json` の FAQ で答える
