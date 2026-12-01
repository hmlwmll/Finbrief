-- 머니포켓 · moneypocket — Supabase 스키마
-- Supabase 대시보드 → SQL Editor 에 그대로 붙여 넣고 Run 하면 됩니다.
-- (한 번만 실행하면 되고, 다시 실행해도 안전합니다)

-- 1) 표 만들기 -------------------------------------------------------------
create table if not exists public.scraps (
  user_id    uuid        not null references auth.users(id) on delete cascade,
  issue_id   text        not null,
  created_at timestamptz not null default now(),
  primary key (user_id, issue_id)
);

create table if not exists public.memos (
  user_id    uuid        not null references auth.users(id) on delete cascade,
  issue_id   text        not null,
  content    text        not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, issue_id)
);

-- 2) 행 수준 보안(RLS): 로그인한 본인 행만 읽고 쓸 수 있게 -------------------
alter table public.scraps enable row level security;
alter table public.memos  enable row level security;

drop policy if exists "own scraps" on public.scraps;
create policy "own scraps" on public.scraps
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "own memos" on public.memos;
create policy "own memos" on public.memos
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- 3) 확인 -----------------------------------------------------------------
-- select count(*) from public.scraps;
-- select count(*) from public.memos;
