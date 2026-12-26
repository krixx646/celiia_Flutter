-- Long-term memory for Celia: stable facts plus short conversation summaries.
-- Shared by text chat and Avatar Mode. Safe to run more than once.
--
-- Access model matches chat_conversations / user_profiles:
-- RLS on, no anon/authenticated policies, backend uses the service role
-- after verifying the Firebase ID token. New public tables are not exposed
-- to the Data API automatically, so service_role is granted explicitly.

create table if not exists public.user_memory_facts (
  id uuid primary key default gen_random_uuid(),
  user_id text not null,
  category text not null,
  fact text not null,
  normalized_key text not null,
  confidence real not null default 0.7,
  source_conversation_id uuid references public.chat_conversations(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint user_memory_facts_category_check
    check (category in (
      'goal', 'diet', 'injury', 'preference', 'schedule', 'habit', 'equipment', 'other'
    )),
  constraint user_memory_facts_fact_len check (char_length(fact) between 1 and 280),
  constraint user_memory_facts_key_len check (char_length(normalized_key) between 1 and 80)
);

create unique index if not exists user_memory_facts_user_key_uidx
  on public.user_memory_facts (user_id, normalized_key);

create index if not exists user_memory_facts_user_updated_idx
  on public.user_memory_facts (user_id, updated_at desc);

create table if not exists public.user_memory_episodes (
  id uuid primary key default gen_random_uuid(),
  user_id text not null,
  conversation_id uuid unique references public.chat_conversations(id) on delete set null,
  mode text not null default 'chat',
  summary text not null default '',
  open_loops text[] not null default '{}',
  message_count int not null default 0,
  last_summarized_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint user_memory_episodes_mode_check check (mode in ('chat', 'avatar')),
  constraint user_memory_episodes_summary_len check (char_length(summary) <= 600)
);

create index if not exists user_memory_episodes_user_updated_idx
  on public.user_memory_episodes (user_id, updated_at desc);

alter table public.user_memory_facts enable row level security;
alter table public.user_memory_episodes enable row level security;

revoke all on table public.user_memory_facts from anon, authenticated;
revoke all on table public.user_memory_episodes from anon, authenticated;

grant select, insert, update, delete on table public.user_memory_facts to service_role;
grant select, insert, update, delete on table public.user_memory_episodes to service_role;
