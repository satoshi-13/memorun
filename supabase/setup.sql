-- =========================================================
-- マイメモ (Phase B: Supabase) 初期セットアップSQL
-- Supabase の「SQL Editor」に貼り付けて「Run」を押してください
-- =========================================================

-- 1. memos テーブル（Phase A のスプレッドシートと完全互換）
create table if not exists public.memos (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  type text not null default 'text', -- 'text' | 'voice' | 'image' | 'photo'
  content text default '',
  image_url text default ''
);

-- 検索・並び替えを爆速にするインデックス
create index if not exists idx_memos_created_at on public.memos (created_at desc);

-- 2. reports テーブル（日報保存用）
create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  date text not null,
  created_at timestamptz not null default now(),
  content text not null
);

-- 3. Row Level Security (RLS) 設定
-- ※個人利用でログインなしですぐ動かせる設定です。
--  将来的に認証（Supabase Auth）を入れる場合はポリシーを変更してください。
alter table public.memos enable row level security;
alter table public.reports enable row level security;

drop policy if exists "Allow all access to memos" on public.memos;
create policy "Allow all access to memos"
  on public.memos for all
  using (true)
  with check (true);

drop policy if exists "Allow all access to reports" on public.reports;
create policy "Allow all access to reports"
  on public.reports for all
  using (true)
  with check (true);

-- 4. 画像保存用 Storage バケットの作成（memo-images）
insert into storage.buckets (id, name, public)
values ('memo-images', 'memo-images', true)
on conflict (id) do nothing;

-- Storage へのアップロード・閲覧を許可
drop policy if exists "Public Access memo-images" on storage.objects;
create policy "Public Access memo-images"
  on storage.objects for select
  using (bucket_id = 'memo-images');

drop policy if exists "Allow upload memo-images" on storage.objects;
create policy "Allow upload memo-images"
  on storage.objects for insert
  with check (bucket_id = 'memo-images');

drop policy if exists "Allow delete memo-images" on storage.objects;
create policy "Allow delete memo-images"
  on storage.objects for delete
  using (bucket_id = 'memo-images');
