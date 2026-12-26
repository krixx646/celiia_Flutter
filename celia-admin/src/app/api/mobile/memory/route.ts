import { NextRequest, NextResponse } from 'next/server';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import {
  clearUserMemory,
  deleteUserMemoryItem,
  listUserMemory,
} from '@/lib/celiaAgent/memory';
import { publicError } from '@/lib/apiError';

export const runtime = 'nodejs';
export const maxDuration = 30;

function unauthorized() {
  return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
}

/** The signed-in user's remembered facts and conversation summaries. */
export async function GET(req: NextRequest) {
  try {
    const user = await verifyFirebaseUser(req);
    if (!user) return unauthorized();

    const listed = await listUserMemory(user.uid);
    if (!listed.ok) {
      return publicError('Could not load memory', 500, {
        logLabel: '[memory]',
        details: listed.error,
      });
    }

    return NextResponse.json({
      facts: listed.memory.facts.map((fact) => ({
        id: fact.id,
        category: fact.category,
        fact: fact.fact,
        source: fact.source,
        updatedAt: fact.updatedAt,
      })),
      episodes: listed.memory.episodes.map((episode) => ({
        id: episode.id,
        mode: episode.mode,
        summary: episode.summary,
        openLoops: episode.openLoops,
        updatedAt: episode.updatedAt,
      })),
    });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[memory]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}

/**
 * Deletes one memory item (`?type=fact|episode&id=`) or, with no query,
 * clears everything Celia remembers for this account. Chat history stays.
 */
export async function DELETE(req: NextRequest) {
  try {
    const user = await verifyFirebaseUser(req);
    if (!user) return unauthorized();

    const type = req.nextUrl.searchParams.get('type');
    const id = req.nextUrl.searchParams.get('id')?.trim() || '';

    if (!type && !id) {
      const cleared = await clearUserMemory(user.uid);
      if (!cleared.ok) {
        return publicError('Could not clear memory', 500, {
          logLabel: '[memory]',
          details: cleared.error,
        });
      }
      return NextResponse.json({ cleared: true });
    }

    if ((type !== 'fact' && type !== 'episode') || !id) {
      return NextResponse.json(
        { error: 'Provide type=fact or type=episode and an id' },
        { status: 400 }
      );
    }

    const deleted = await deleteUserMemoryItem(user.uid, type, id);
    if (!deleted.ok) {
      return NextResponse.json(
        { error: deleted.error },
        { status: deleted.missing ? 404 : 500 }
      );
    }

    return NextResponse.json({ deleted: true });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[memory]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}
