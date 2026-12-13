-- Jalankan sekali di Supabase: SQL Editor → New query → paste → Run
create table if not exists public.ruvieh_items (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  kind text not null check (kind in ('tx','goal','acct','set')),
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create index if not exists ruvieh_items_user on public.ruvieh_items(user_id);
alter table public.ruvieh_items enable row level security;
create policy "ruvieh select own" on public.ruvieh_items for select using (auth.uid() = user_id);
create policy "ruvieh insert own" on public.ruvieh_items for insert with check (auth.uid() = user_id);
create policy "ruvieh update own" on public.ruvieh_items for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "ruvieh delete own" on public.ruvieh_items for delete using (auth.uid() = user_id);
