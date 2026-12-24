-- Kør én gang i Supabase under SQL Editor.
create table if not exists public.budget_items (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null check (length(id) between 1 and 64),
  data jsonb not null check (pg_column_size(data) < 100000),
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.budget_items enable row level security;
revoke all on public.budget_items from anon;
grant select, insert, update, delete on public.budget_items to authenticated;
drop policy if exists "kun egne poster" on public.budget_items;
create policy "kun egne poster" on public.budget_items for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
