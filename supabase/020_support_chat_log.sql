-- Ground Work — help chat usage log (daily cap per shop)
-- Run in Supabase Dashboard -> SQL Editor, in a fresh query tab, AFTER
-- 019_alert_consent.sql. Additive and safe to run more than once.
--
-- One row per help-chat question that was sent to Claude. /api/support counts a
-- shop's rows from the last 24 hours to enforce a daily limit, so one shop (or a
-- script using one account) can't run up the Claude bill. Server-only.

create table if not exists public.support_chat_log (
  id         bigint generated always as identity primary key,
  shop_id    uuid not null references public.shops(id) on delete cascade,
  created_at timestamptz not null default now()
);

create index if not exists support_chat_log_shop_idx on public.support_chat_log (shop_id, created_at desc);

alter table public.support_chat_log enable row level security;
revoke all on public.support_chat_log from anon, authenticated;
