import { NextRequest, NextResponse } from 'next/server';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { publicError } from '@/lib/apiError';
import {
  averageConfidence,
  normalizeLoggedAt,
  normalizeMealItems,
  normalizeMealProvider,
  normalizeMealTitle,
  normalizeMealWarnings,
  totalsFromItems,
} from '@/lib/mealPayload';

export const runtime = 'nodejs';
export const maxDuration = 30;

type LogMealBody = {
  title?: unknown;
  provider?: unknown;
  confidence?: unknown;
  items?: unknown;
  warnings?: unknown;
  loggedAt?: unknown;
};

export async function POST(req: NextRequest) {
  try {
    if (!process.env.NEXT_PUBLIC_SUPABASE_URL || !process.env.SUPABASE_SERVICE_ROLE_KEY) {
      return NextResponse.json({ error: 'Supabase service is not configured' }, { status: 500 });
    }

    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const body = (await req.json()) as LogMealBody;
    const items = normalizeMealItems(body.items);
    if (items.length === 0) {
      return NextResponse.json({ error: 'No food items to log' }, { status: 400 });
    }

    const totals = totalsFromItems(items);
    const payload = {
      user_id: user.uid,
      title: normalizeMealTitle(body.title),
      calories: totals.calories,
      protein_grams: totals.proteinGrams,
      carbs_grams: totals.carbsGrams,
      fat_grams: totals.fatGrams,
      confidence: averageConfidence(items, body.confidence),
      provider: normalizeMealProvider(body.provider),
      items,
      warnings: normalizeMealWarnings(body.warnings),
      logged_at: normalizeLoggedAt(body.loggedAt),
    };

    const supabase = getSupabaseAdmin();
    const { data, error } = await supabase.from('user_meals').insert(payload).select().single();
    if (error) {
      return publicError('Failed to save meal', 500, {
        logLabel: '[log-meal]',
        details: error.message,
      });
    }

    return NextResponse.json({ meal: data });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[log-meal]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}
