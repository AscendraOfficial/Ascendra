-- Run in Supabase SQL Editor before enabling Learn onboarding.
create table if not exists public.learn_account_preferences (
    account_id text primary key,
    preferred_role text not null check (preferred_role in ('student', 'teacher')),
    school text not null default '' check (char_length(school) <= 120)
);
alter table public.learn_account_preferences enable row level security;
revoke all on public.learn_account_preferences from anon, authenticated;
grant select, insert, update, delete on public.learn_account_preferences to service_role;
