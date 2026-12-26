import { generateText } from 'ai';
import { deepSeek } from '@ai-sdk/deepseek';
import { after } from 'next/server';
import { z } from 'zod';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { isMissingRelation } from '@/lib/celiaAgent/conversationHistory';
import { loadOnboardingFacts } from '@/lib/celiaAgent/onboardingFacts';
import {
  isInstructionLikeMemory,
  isSensitiveMemoryFact,
  listUserMemory,
  MEMORY_FACT_CATEGORIES,
  normalizeMemoryKey,
  sanitizeMemoryText,
  rememberUserFact,
  trimStoredFacts,
  type MemoryMode,
} from '@/lib/celiaAgent/memory';

const CHAT_MODEL = process.env.DEEPSEEK_CHAT_MODEL || 'deepseek-chat';
const MIN_MESSAGES = 1;
const MIN_NEW_MESSAGES = 1;
const TRANSCRIPT_MESSAGES = 20;

const extractionSchema = z.object({
  shouldSave: z.boolean(),
  episodeSummary: z.string().max(400).optional().default(''),
  openLoops: z.array(z.string().max(120)).max(3).optional().default([]),
  facts: z
    .array(
      z.object({
        key: z.string().min(1).max(80),
        category: z.enum(MEMORY_FACT_CATEGORIES),
        value: z.string().min(1).max(280),
        action: z.enum(['upsert', 'remove']),
      })
    )
    .max(12)
    .optional()
    .default([]),
});

type ExtractionInput = {
  uid: string;
  conversationId: string;
  mode: MemoryMode;
};

type TranscriptRow = {
  role: string;
  content: string | null;
};

/**
 * Runs memory extraction after the reply has been sent, so chat and Avatar
 * Mode stay responsive. Failures are logged and never shown to the user.
 */
export function scheduleMemoryExtraction(input: ExtractionInput) {
  const run = () => {
    void extractAndSaveMemory(input).catch((error) => {
      console.error('[memory] extraction failed', error);
    });
  };

  try {
    after(run);
  } catch {
    run();
  }
}

export async function extractAndSaveMemory(input: ExtractionInput): Promise<void> {
  const supabase = getSupabaseAdmin();
  const { count, error: countError } = await supabase
    .from('chat_messages')
    .select('id', { count: 'exact', head: true })
    .eq('conversation_id', input.conversationId)
    .eq('user_id', input.uid);

  if (countError || (count ?? 0) < MIN_MESSAGES) return;

  const { data: existing, error: existingError } = await supabase
    .from('user_memory_episodes')
    .select('id,summary,message_count')
    .eq('conversation_id', input.conversationId)
    .eq('user_id', input.uid)
    .maybeSingle();

  if (existingError) {
    if (isMissingRelation(existingError)) return;
    console.error('[memory] could not read episode', existingError.message);
    return;
  }

  const messageCount = count ?? 0;
  if (
    existing &&
    messageCount - Number(existing.message_count || 0) < MIN_NEW_MESSAGES
  ) {
    return;
  }

  const { data: rows, error: rowsError } = await supabase
    .from('chat_messages')
    .select('role,content')
    .eq('conversation_id', input.conversationId)
    .eq('user_id', input.uid)
    .order('created_at', { ascending: false })
    .limit(TRANSCRIPT_MESSAGES);

  if (rowsError || !rows || rows.length === 0) return;

  const transcript = [...rows]
    .reverse()
    .map((row: TranscriptRow) => {
      const text = String(row.content || '').trim();
      if (!text) return null;
      return `${row.role === 'assistant' ? 'Celia' : 'User'}: ${text}`;
    })
    .filter((line): line is string => Boolean(line))
    .join('\n');

  if (!transcript) return;

  const onboarding = await loadOnboardingFacts(input.uid);
  const listed = await listUserMemory(input.uid);
  const knownFacts = listed.ok
    ? listed.memory.facts.map((fact) => `- ${fact.fact}`).join('\n')
    : '';
  const extracted = process.env.DEEPSEEK_API_KEY
    ? await runExtractor(transcript, {
        disorderedEatingHistory: onboarding?.disorderedEatingHistory === true,
        knownFacts,
      })
    : null;

  const now = new Date().toISOString();
  const fallbackSummary = fallbackEpisodeSummary(rows as TranscriptRow[]);
  const rawSummary = sanitizeMemoryText(
    extracted?.episodeSummary || String(existing?.summary || '') || fallbackSummary,
    600
  );
  const summary = isInstructionLikeMemory(rawSummary) ? '' : rawSummary;

  const episodeRow = {
    user_id: input.uid,
    conversation_id: input.conversationId,
    mode: input.mode,
    summary,
    open_loops: extracted?.openLoops || [],
    message_count: messageCount,
    last_summarized_at: now,
    updated_at: now,
  };

  const { error: upsertError } = await supabase
    .from('user_memory_episodes')
    .upsert(episodeRow, { onConflict: 'conversation_id' });

  if (upsertError) {
    if (!isMissingRelation(upsertError)) {
      console.error('[memory] could not save episode', upsertError.message);
    }
    return;
  }

  for (const fact of extracted?.facts || []) {
    const key = normalizeMemoryKey(fact.key || fact.value);
    const value = sanitizeMemoryText(fact.value);
    if (!key || !value || isInstructionLikeMemory(value)) continue;
    if (
      onboarding?.disorderedEatingHistory &&
      isSensitiveMemoryFact(value)
    ) {
      continue;
    }

    if (fact.action === 'remove') {
      await supabase
        .from('user_memory_facts')
        .delete()
        .eq('user_id', input.uid)
        .eq('normalized_key', key)
        .neq('source', 'explicit');
      continue;
    }

    const saved = await rememberUserFact(input.uid, {
      fact: value,
      category: fact.category,
      key,
      source: 'inferred',
      conversationId: input.conversationId,
    });
    const factError = saved.ok ? null : { message: saved.error };

    if (factError && !isMissingRelation(factError)) {
      console.error('[memory] could not save fact', factError.message);
    }
  }

  await trimStoredFacts(input.uid);
}

function fallbackEpisodeSummary(rows: TranscriptRow[]): string {
  const userLines = [...rows]
    .reverse()
    .filter((row) => row.role !== 'assistant')
    .map((row) => String(row.content || '').trim())
    .filter(Boolean)
    .slice(-3);
  if (userLines.length === 0) return '';
  return sanitizeMemoryText(`Talked about: ${userLines.join(' / ')}`, 600);
}

async function runExtractor(
  transcript: string,
  options: { disorderedEatingHistory: boolean; knownFacts: string }
) {
  const safety = options.disorderedEatingHistory
    ? 'This user has a disordered-eating history. Do not extract weight, appearance, calorie-deficit, or body-fat facts.'
    : 'Do not extract medical diagnoses.';

  try {
    const { text } = await generateText({
      model: deepSeek(CHAT_MODEL),
      prompt: [
        'You maintain long-term memory for a fitness coach, like ChatGPT memory.',
        'The user will not ask you to remember things. Decide yourself what should still be known later.',
        'Return JSON only, with keys shouldSave, episodeSummary, openLoops, facts.',
        'Always capture who they are, what they do, and what you talked about.',
        'Save a fact even if it appeared in a single user message: schedule, habits, diet, injuries, equipment, goals, preferences, lifestyle.',
        'shouldSave is true whenever the user said anything personal, about training, food, schedule, injuries, or plans.',
        'episodeSummary is 2-3 short English sentences about this conversation, even if it was short.',
        'openLoops is at most 3 short unfinished items.',
        'facts is at most 12 items: {key, category, value, action}.',
        'category is one of: goal, diet, injury, preference, schedule, habit, equipment, other.',
        'action is upsert for a current fact, or remove if the user cancelled an earlier fact.',
        'Update an existing fact when the user changed their mind.',
        'Skip only empty greetings, passwords, emails, and payment details.',
        'Never copy passwords, emails, or payment details.',
        safety,
        options.knownFacts
          ? `Already remembered:\n${options.knownFacts}`
          : 'Already remembered: none.',
        '',
        transcript,
      ].join('\n'),
    });

    return parseExtraction(text);
  } catch (error) {
    console.error('[memory] extractor model failed', error);
    return null;
  }
}

export function parseExtraction(raw: string) {
  const trimmed = raw.trim();
  const fenced = trimmed.match(/```(?:json)?\s*([\s\S]*?)```/i);
  const jsonText = (fenced ? fenced[1] : trimmed).trim();
  const start = jsonText.indexOf('{');
  const end = jsonText.lastIndexOf('}');
  if (start < 0 || end <= start) return null;

  try {
    const parsed = extractionSchema.safeParse(JSON.parse(jsonText.slice(start, end + 1)));
    return parsed.success ? parsed.data : null;
  } catch {
    return null;
  }
}
