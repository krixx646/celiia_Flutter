-- Security hardening: lock billing RPCs to the service role, bind workout
-- completion to the signed-in Firebase user, and drop leftover routines
-- write policies that trusted a non-Firebase admin claim or created_by='ai'.
-- Safe to run more than once.

-- ── billing / quota RPCs ───────────────────────────────────────────────────
-- These functions take p_user_id from the caller. The mobile backend verifies
-- the Firebase ID token and then calls them with the service role. Clients
-- must not be able to invoke them with the anon key.

revoke all on function public.consume_body_scan_quota(text, integer) from public, anon, authenticated;
revoke all on function public.refund_body_scan_quota(text) from public, anon, authenticated;
revoke all on function public.grant_body_scan_scans(text, integer) from public, anon, authenticated;
revoke all on function public.redeem_scanner_code(text, text) from public, anon, authenticated;
revoke all on function public.record_purchase_and_grant(text, text, text, text, text, integer, jsonb) from public, anon, authenticated;

grant execute on function public.consume_body_scan_quota(text, integer) to service_role;
grant execute on function public.refund_body_scan_quota(text) to service_role;
grant execute on function public.grant_body_scan_scans(text, integer) to service_role;
grant execute on function public.redeem_scanner_code(text, text) to service_role;
grant execute on function public.record_purchase_and_grant(text, text, text, text, text, integer, jsonb) to service_role;

-- ── workout completion ─────────────────────────────────────────────────────
-- The app still calls this RPC with the user's Firebase ID token. Bind the
-- update to that uid so a guessed user_routines id cannot bump someone else's
-- streak even if a policy is missing.

create or replace function public.increment_routine_completion(routine_id uuid)
  returns void
  language plpgsql
  as $function$
begin
  update user_routines
  set
    times_completed = times_completed + 1,
    last_played_at = now()
  where user_routines.id = increment_routine_completion.routine_id
    and user_routines.user_id = public.firebase_uid();
end;
$function$;

revoke all on function public.increment_routine_completion(uuid) from public;
grant execute on function public.increment_routine_completion(uuid) to anon, authenticated, service_role;

-- ── routines catalogue ─────────────────────────────────────────────────────
alter table public.routines enable row level security;

drop policy if exists "Routines are insertable by admins" on public.routines;
drop policy if exists "Service can insert routines" on public.routines;
drop policy if exists "Allow service role insert on routines" on public.routines;
drop policy if exists "Routines are updatable by admins" on public.routines;
drop policy if exists "Routines are deletable by admins" on public.routines;

create policy "Allow service role insert on routines"
  on public.routines
  for insert
  to service_role
  with check (true);

drop policy if exists "Published routines are viewable by everyone" on public.routines;
drop policy if exists "Anyone can view published routines" on public.routines;
create policy "Published routines are viewable by everyone"
  on public.routines
  for select
  using (is_published = true);

drop policy if exists "Owners can read their own routines" on public.routines;
create policy "Owners can read their own routines"
  on public.routines
  for select
  using (created_by is not null and created_by = public.firebase_uid());
