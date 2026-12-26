-- Shared API rate limits and least-privilege grants. Safe to run more than once.
-- The table is server-only: RLS is on, and anon/authenticated get no access.

create table if not exists public.api_rate_limits (
  bucket_key text primary key,
  hit_count integer not null,
  reset_at timestamptz not null
);

alter table public.api_rate_limits enable row level security;

revoke all on table public.api_rate_limits from public, anon, authenticated;
grant select, insert, update, delete on table public.api_rate_limits to service_role;

create or replace function public.consume_api_rate_limit(
  p_key text,
  p_limit integer,
  p_window_ms integer
)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  now_ts timestamptz := clock_timestamp();
  rec public.api_rate_limits%rowtype;
  window_interval interval;
begin
  if p_key is null or length(trim(p_key)) = 0 or p_limit is null or p_limit < 1
     or p_window_ms is null or p_window_ms < 1 then
    return false;
  end if;

  window_interval := make_interval(secs => (p_window_ms::numeric / 1000.0));

  insert into public.api_rate_limits as t (bucket_key, hit_count, reset_at)
  values (trim(p_key), 1, now_ts + window_interval)
  on conflict (bucket_key) do update
    set
      hit_count = case
        when t.reset_at <= now_ts then 1
        else t.hit_count + 1
      end,
      reset_at = case
        when t.reset_at <= now_ts then now_ts + window_interval
        else t.reset_at
      end
  returning * into rec;

  -- Keep the table small without a separate cron job.
  if random() < 0.01 then
    delete from public.api_rate_limits
    where reset_at < now_ts - interval '1 day';
  end if;

  return rec.hit_count <= p_limit;
end;
$$;

revoke all on function public.consume_api_rate_limit(text, integer, integer)
  from public, anon, authenticated;
grant execute on function public.consume_api_rate_limit(text, integer, integer)
  to service_role;
