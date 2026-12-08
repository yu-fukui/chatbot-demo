-- お問い合わせチャット・公開デモ版：1日の利用回数（使いすぎを防ぐため）
-- 「見積・売上管理（デモ）」のプロジェクトに同居させるので、表と関数の名前は demo_chat_ で始める
create table if not exists public.demo_chat_usage (
  bot   text not null,
  day   date not null,            -- 日本時間の日付
  count integer not null default 0,
  primary key (bot, day)
);
alter table public.demo_chat_usage enable row level security;

-- 1回数えて、数えたあとの回数を返す（Edge Function から service_role で呼ぶ）
create or replace function public.demo_chat_count(p_bot text, p_day date)
returns integer language sql security definer set search_path = public as $$
  insert into demo_chat_usage (bot, day, count) values (p_bot, p_day, 1)
  on conflict (bot, day) do update set count = demo_chat_usage.count + 1
  returning count;
$$;

-- 権限：サイトからは直接触らせない。Edge Function（service_role）だけ
revoke all on public.demo_chat_usage from anon, authenticated;
grant select, insert, update on public.demo_chat_usage to service_role;
revoke execute on function public.demo_chat_count(text, date) from public, anon, authenticated;
grant execute on function public.demo_chat_count(text, date) to service_role;
