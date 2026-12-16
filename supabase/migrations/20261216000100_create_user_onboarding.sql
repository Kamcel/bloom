create table if not exists public.user_onboarding (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  current_step integer not null default 0
    check (current_step >= 0),
  completed boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_onboarding enable row level security;

drop policy if exists "Users can read their own onboarding"
  on public.user_onboarding;
create policy "Users can read their own onboarding"
  on public.user_onboarding for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own onboarding"
  on public.user_onboarding;
create policy "Users can create their own onboarding"
  on public.user_onboarding for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own onboarding"
  on public.user_onboarding;
create policy "Users can update their own onboarding"
  on public.user_onboarding for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own onboarding"
  on public.user_onboarding;
create policy "Users can delete their own onboarding"
  on public.user_onboarding for delete to authenticated
  using (auth.uid() = user_id);
