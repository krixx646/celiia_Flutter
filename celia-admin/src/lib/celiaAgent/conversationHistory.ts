import type { UIMessage } from 'ai';
import type { SupabaseClient } from '@supabase/supabase-js';

/** Recent turns kept in the model prompt. Older turns drop off so a long
 * thread cannot grow the prompt without bound. */
export const MAX_HISTORY_MESSAGES = 40;

type HistoryRow = {
  id: unknown;
  role: unknown;
  parts: unknown;
};

/**
 * Turns a newest-first query result into chronological UI messages.
 *
 * The chat and avatar routes both used to ask for the oldest 40 rows, so once
 * a thread passed 40 messages Celia stopped seeing the latest turns. Callers
 * must pass rows ordered by `created_at` descending.
 */
export function historyFromNewestFirst(
  rows: HistoryRow[] | null | undefined
): UIMessage[] {
  return [...(rows || [])].reverse().map((row) => ({
    id: String(row.id),
    role: row.role as UIMessage['role'],
    parts: (Array.isArray(row.parts) ? row.parts : []) as UIMessage['parts'],
  }));
}

/** Loads the most recent messages in a conversation, oldest of that window first. */
export async function loadRecentConversationHistory(
  supabase: SupabaseClient,
  conversationId: string,
  limit = MAX_HISTORY_MESSAGES
): Promise<UIMessage[]> {
  const { data: historyRows } = await supabase
    .from('chat_messages')
    .select('id,role,parts')
    .eq('conversation_id', conversationId)
    .order('created_at', { ascending: false })
    .limit(limit);

  return historyFromNewestFirst(historyRows);
}

export function isMissingRelation(
  error: { code?: string; message?: string } | null | undefined
): boolean {
  if (!error) return false;
  return (
    error.code === '42P01' ||
    error.code === 'PGRST205' ||
    /does not exist|could not find the table/i.test(error.message || '')
  );
}
