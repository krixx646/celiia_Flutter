import { NextRequest, NextResponse } from 'next/server';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { clientIp, consumeRateLimit, rateLimitResponse } from '@/lib/rateLimit';
import { publicError } from '@/lib/apiError';

export const runtime = 'nodejs';

type RedeemBody = {
  code?: string;
};

export async function POST(req: NextRequest) {
  try {
    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    if (
      !(await consumeRateLimit(`redeem:${user.uid}`, 8, 10 * 60_000)) ||
      !(await consumeRateLimit(`redeem-ip:${clientIp(req)}`, 20, 10 * 60_000))
    ) {
      return rateLimitResponse();
    }

    const body = (await req.json()) as RedeemBody;
    const code = (body.code || '').trim();
    if (!code) {
      return NextResponse.json(
        { error: 'That code could not be redeemed', code: 'invalid' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();
    const { data, error } = await supabase.rpc('redeem_scanner_code', {
      p_user_id: user.uid,
      p_code: code,
    });

    if (error) {
      return publicError('Could not redeem code', 500, {
        logLabel: '[redeem]',
        details: error.message,
        extra: { code: 'redeemFailed' },
      });
    }

    const row = Array.isArray(data) ? data[0] : data;
    if (!row?.ok) {
      return NextResponse.json(
        {
          error: 'That code could not be redeemed',
          code: 'invalid',
        },
        { status: 400 }
      );
    }

    return NextResponse.json({
      ok: true,
      scansGranted: Number(row.scans_granted || 0),
      remaining: Number(row.remaining || 0),
    });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[redeem]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}
