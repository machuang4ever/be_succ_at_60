create table if not exists public.financial_settings (
  user_id uuid primary key references auth.users (id) on delete cascade,
  settings jsonb not null check (jsonb_typeof(settings) = 'object'),
  updated_at timestamptz not null default now()
);

alter table public.financial_settings enable row level security;

revoke all on table public.financial_settings from anon;
grant select, insert, update on table public.financial_settings to authenticated;

drop policy if exists "Users can read their financial settings" on public.financial_settings;
create policy "Users can read their financial settings"
  on public.financial_settings
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their financial settings" on public.financial_settings;
create policy "Users can insert their financial settings"
  on public.financial_settings
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their financial settings" on public.financial_settings;
create policy "Users can update their financial settings"
  on public.financial_settings
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
