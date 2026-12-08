-- お問い合わせチャット・公開デモ版：管理者ページから入れ替える資料（募集要項・取り扱い・FAQ）
-- 上げるたびに1行足し、種類ごとに一番新しい行をボットが読む（前の版は残るので元に戻せる）
create table if not exists public.demo_chat_docs (
  id         bigint generated always as identity primary key,
  bot        text not null,
  kind       text not null check (kind in ('youkou', 'toriatsukai', 'faq')),
  body       text not null default '',            -- 募集要項・取り扱いの本文
  faq        jsonb not null default '[]'::jsonb,  -- FAQ（[{q, a, src, k}]）
  file_name  text not null default '',
  created_by text not null default '',            -- 上げた人のメールアドレス
  created_at timestamptz not null default now()
);
create index if not exists demo_chat_docs_latest on public.demo_chat_docs (bot, kind, id desc);
alter table public.demo_chat_docs enable row level security;

-- 管理者（メールアドレスで登録。中身はリポジトリに書かず、表に直接入れる）
create table if not exists public.demo_chat_admins (
  email text primary key
);
alter table public.demo_chat_admins enable row level security;

-- ログイン中の人が管理者かどうか
create or replace function public.demo_chat_is_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from demo_chat_admins where lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));
$$;

-- 管理者だけが資料を読み書きできる（消す・書き換えるはしない。元に戻すときは前の版を新しい行として足す）
create policy demo_chat_docs_admin_select on public.demo_chat_docs for select to authenticated using (public.demo_chat_is_admin());
create policy demo_chat_docs_admin_insert on public.demo_chat_docs for insert to authenticated
  with check (public.demo_chat_is_admin() and created_by = coalesce(auth.jwt() ->> 'email', ''));
create policy demo_chat_admins_self on public.demo_chat_admins for select to authenticated using (public.demo_chat_is_admin());

-- 権限：サイトから鍵なしでは触らせない。管理者ページ（ログイン後）は読む・足すだけ。ボット（service_role）は読む
revoke all on public.demo_chat_docs from anon, authenticated;
revoke all on public.demo_chat_admins from anon, authenticated;
grant select, insert on public.demo_chat_docs to authenticated;
grant select on public.demo_chat_admins to authenticated;
grant select, insert on public.demo_chat_docs to service_role;
grant select on public.demo_chat_admins to service_role;
revoke execute on function public.demo_chat_is_admin() from public, anon;
grant execute on function public.demo_chat_is_admin() to authenticated, service_role;
