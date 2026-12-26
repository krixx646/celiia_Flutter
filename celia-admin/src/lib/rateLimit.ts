import { NextResponse } from 'next/server';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';

type Bucket = { count: number; resetAt: number };

const buckets = new Map<string, Bucket>();
const MAX_BUCKETS = 5_000;

function prune(now: number) {
  if (buckets.size < MAX_BUCKETS) return;
  for (const [key, bucket] of buckets) {
    if (now >= bucket.resetAt) buckets.delete(key);
  }
  if (buckets.size < MAX_BUCKETS) return;
  const oldest = buckets.keys().next().value;
  if (oldest) buckets.delete(oldest);
}

/** In-memory fallback used when the shared rate-limit table is unavailable. */
export function consumeRateLimitMemory(
  key: string,
  limit: number,
  windowMs: number
): boolean {
  const now = Date.now();
  prune(now);
  const current = buckets.get(key);
  if (!current || now >= current.resetAt) {
    buckets.set(key, { count: 1, resetAt: now + windowMs });
    return true;
  }
  if (current.count >= limit) return false;
  current.count += 1;
  return true;
}

function missingRateLimitStore(error: { message?: string; code?: string } | null) {
  const message = (error?.message || '').toLowerCase();
  return (
    error?.code === 'PGRST202' ||
    error?.code === '42883' ||
    message.includes('consume_api_rate_limit') ||
    message.includes('could not find the function') ||
    message.includes('does not exist')
  );
}

/**
 * Returns true when the caller is still inside the allowed window.
 * Uses a shared Postgres counter when the hardening migration is applied,
 * otherwise falls back to the per-instance memory bucket.
 */
export async function consumeRateLimit(
  key: string,
  limit: number,
  windowMs: number
): Promise<boolean> {
  if (!consumeRateLimitMemory(key, limit, windowMs)) return false;

  try {
    const supabase = getSupabaseAdmin();
    const { data, error } = await supabase.rpc('consume_api_rate_limit', {
      p_key: key,
      p_limit: limit,
      p_window_ms: windowMs,
    });
    if (error) {
      if (!missingRateLimitStore(error)) {
        console.error('[rateLimit] shared counter failed', error.message);
      }
      return true;
    }
    return data !== false;
  } catch (error) {
    console.error('[rateLimit] shared counter unavailable', error);
    return true;
  }
}

export function rateLimitResponse() {
  return NextResponse.json(
    { error: 'Too many requests', code: 'rateLimited' },
    { status: 429 }
  );
}

export function clientIp(req: Request): string {
  const forwarded = req.headers.get('x-forwarded-for') || '';
  const first = forwarded.split(',')[0]?.trim();
  return first || req.headers.get('x-real-ip') || 'unknown';
}
