import { NextRequest, NextResponse } from 'next/server';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { publicError } from '@/lib/apiError';
import {
  normalizeMealItems,
  normalizeMealTitle,
  normalizeMealWarnings,
  totalsFromItems,
} from '@/lib/mealPayload';

export const runtime = 'nodejs';
export const maxDuration = 30;

type UpdateMealBody = {
  title?: unknown;
  items?: unknown;
  warnings?: unknown;
};

export async function PATCH(
  req: NextRequest,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    if (!process.env.NEXT_PUBLIC_SUPABASE_URL || !process.env.SUPABASE_SERVICE_ROLE_KEY) {
      return NextResponse.json({ error: 'Supabase service is not configured' }, { status: 500 });
    }

    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { id } = await params;
    const body = (await req.json()) as UpdateMealBody;
    const items = normalizeMealItems(body.items);
    if (items.length === 0) {
      return NextResponse.json({ error: 'Meal must have at least one item' }, { status: 400 });
    }

    const totals = totalsFromItems(items);
    const payload = {
      title: normalizeMealTitle(body.title),
      calories: totals.calories,
      protein_grams: totals.proteinGrams,
      carbs_grams: totals.carbsGrams,
      fat_grams: totals.fatGrams,
      items,
      warnings: normalizeMealWarnings(body.warnings),
    };

    const supabase = getSupabaseAdmin();
    const { data, error } = await supabase
      .from('user_meals')
      .update(payload)
      .eq('id', id)
      .eq('user_id', user.uid)
      .select()
      .single();

    if (error) {
      return publicError('Failed to update meal', 500, {
        logLabel: '[meals]',
        details: error.message,
      });
    }

    return NextResponse.json({ meal: data });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[meals]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}

export async function DELETE(
  req: NextRequest,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    if (!process.env.NEXT_PUBLIC_SUPABASE_URL || !process.env.SUPABASE_SERVICE_ROLE_KEY) {
      return NextResponse.json({ error: 'Supabase service is not configured' }, { status: 500 });
    }

    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { id } = await params;
    const supabase = getSupabaseAdmin();
    const { error } = await supabase
      .from('user_meals')
      .delete()
      .eq('id', id)
      .eq('user_id', user.uid);

    if (error) {
      return publicError('Failed to delete meal', 500, {
        logLabel: '[meals]',
        details: error.message,
      });
    }

    return NextResponse.json({ ok: true });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[meals]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}
