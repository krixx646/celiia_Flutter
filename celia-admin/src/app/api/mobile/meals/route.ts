import { NextRequest, NextResponse } from 'next/server';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { publicError } from '@/lib/apiError';

export const runtime = 'nodejs';
export const maxDuration = 30;

function safeLimit(value: string | null) {
  const parsed = Number(value);
  if (!Number.isFinite(parsed)) return 50;
  return Math.max(1, Math.min(100, Math.trunc(parsed)));
}

export async function GET(req: NextRequest) {
  try {
    if (!process.env.NEXT_PUBLIC_SUPABASE_URL || !process.env.SUPABASE_SERVICE_ROLE_KEY) {
      return NextResponse.json({ error: 'Supabase service is not configured' }, { status: 500 });
    }

    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const supabase = getSupabaseAdmin();
    const limit = safeLimit(req.nextUrl.searchParams.get('limit'));
    const { data, error } = await supabase
      .from('user_meals')
      .select()
      .eq('user_id', user.uid)
      .order('logged_at', { ascending: false })
      .limit(limit);

    if (error) {
      return publicError('Failed to load meals', 500, {
        logLabel: '[meals]',
        details: error.message,
      });
    }

    return NextResponse.json({ meals: data || [] });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[meals]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}
