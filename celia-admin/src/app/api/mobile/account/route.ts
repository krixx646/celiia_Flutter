import { NextRequest, NextResponse } from 'next/server';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import { isMissingRelation } from '@/lib/celiaAgent/conversationHistory';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { publicError } from '@/lib/apiError';

export const runtime = 'nodejs';
export const maxDuration = 30;

/**
 * Apple Guideline 5.1.1(v): apps that support account creation must also
 * support account deletion. The Firebase Auth identity itself is deleted
 * client-side (it needs the user's own recent-login session); this route
 * wipes everything we hold in Supabase for that uid first, while the
 * caller's ID token is still valid.
 */
export async function DELETE(req: NextRequest) {
  try {
    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const firestoreDeleted = await deleteFirestoreNutritionProfile(req, user.uid);
    if (!firestoreDeleted) {
      return publicError('Could not delete nutrition profile', 500, {
        logLabel: '[account]',
      });
    }

    const supabase = getSupabaseAdmin();

    // Body scan meshes live in Storage rather than a table, so they need
    // removing by prefix before the rows that point at them go.
    const { data: meshes, error: meshListError } = await supabase.storage
      .from('body-meshes')
      .list(user.uid);

    if (meshListError) {
      return publicError('Could not list body scan meshes', 500, {
        logLabel: '[account]',
        details: meshListError.message,
      });
    }

    if (meshes && meshes.length > 0) {
      const { error } = await supabase.storage
        .from('body-meshes')
        .remove(meshes.map((file) => `${user.uid}/${file.name}`));

      if (error) {
        return publicError('Could not delete body scan meshes', 500, {
          logLabel: '[account]',
          details: error.message,
        });
      }
    }

    // Memory is deleted before conversations so a missing memory table cannot
    // leave summaries behind after the chat rows are gone. chat_messages
    // cascades from chat_conversations. user_profiles is the onboarding row
    // keyed by the same Firebase uid.
    const tables = [
      'user_memory_facts',
      'user_memory_episodes',
      'chat_conversations',
      'user_meals',
      'user_routines',
      'routine_requests',
      'body_scans',
      'scanner_code_redemptions',
      'purchases',
      'user_entitlements',
      'user_profiles',
    ] as const;

    for (const table of tables) {
      const { error } = await supabase
        .from(table)
        .delete()
        .eq('user_id', user.uid);

      if (error) {
        // Memory tables land in a later migration. Account deletion must still
        // succeed on a database that has not run it yet.
        if (
          (table === 'user_memory_facts' || table === 'user_memory_episodes') &&
          isMissingRelation(error)
        ) {
          continue;
        }
        return publicError(`Could not delete ${table}`, 500, {
          logLabel: '[account]',
          details: error.message,
        });
      }
    }

    return NextResponse.json({ ok: true });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[account]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}

/** Uses the caller's own ID token so Firestore owner rules can delete the doc. */
async function deleteFirestoreNutritionProfile(req: NextRequest, uid: string) {
  const projectId = process.env.FIREBASE_PROJECT_ID?.trim();
  const auth = req.headers.get('authorization') || '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7).trim() : '';
  if (!projectId || !token) return false;

  try {
    const res = await fetch(
      `https://firestore.googleapis.com/v1/projects/${encodeURIComponent(projectId)}/databases/(default)/documents/users/${encodeURIComponent(uid)}`,
      {
        method: 'DELETE',
        headers: { Authorization: `Bearer ${token}` },
      }
    );
    if (res.ok || res.status === 404) return true;
    console.error('[account] firestore delete failed', res.status);
    return false;
  } catch (error) {
    console.error('[account] firestore delete failed', error);
    return false;
  }
}
