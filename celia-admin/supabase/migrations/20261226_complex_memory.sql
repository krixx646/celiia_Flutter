-- ChatGPT-style saved memories: facts the user asked Celia to keep, plus
-- facts inferred from chat and Avatar Mode. Safe to run more than once.
--
-- Access model stays the same: RLS on, no anon/authenticated policies,
-- backend uses the service role after verifying the Firebase ID token.

alter table public.user_memory_facts
  add column if not exists source text not null default 'inferred';

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'user_memory_facts_source_check'
      and conrelid = 'public.user_memory_facts'::regclass
  ) then
    alter table public.user_memory_facts
      add constraint user_memory_facts_source_check
      check (source in ('explicit', 'inferred'));
  end if;
end $$;

create index if not exists user_memory_facts_user_source_updated_idx
  on public.user_memory_facts (user_id, source, updated_at desc);

grant select, insert, update, delete on table public.user_memory_facts to service_role;
grant select, insert, update, delete on table public.user_memory_episodes to service_role;
