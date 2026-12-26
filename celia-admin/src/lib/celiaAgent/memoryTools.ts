import { tool } from 'ai';
import { z } from 'zod';
import { loadOnboardingFacts } from '@/lib/celiaAgent/onboardingFacts';
import {
  forgetUserFact,
  isSensitiveMemoryFact,
  listUserMemory,
  loadUserMemory,
  MEMORY_FACT_CATEGORIES,
  rememberUserFact,
} from '@/lib/celiaAgent/memory';

const memoryContext = z.object({
  uid: z.string().min(1),
  tzOffsetMinutes: z.number(),
});

/**
 * Saved-memory tools shared by text chat and Avatar Mode.
 * These write only the caller's own memory rows, keyed by the verified uid.
 */
export const memoryTools = {
  remember_memory: tool({
    description:
      'Save a durable fact only if the user explicitly asks you to keep it. Everyday details about who they are, what they do, and what you talked about are saved automatically after chat and Avatar Mode.',
    inputSchema: z.object({
      fact: z
        .string()
        .min(1)
        .max(280)
        .describe('The fact to keep, in one short English sentence.'),
      category: z
        .enum(MEMORY_FACT_CATEGORIES)
        .optional()
        .describe('goal, diet, injury, preference, schedule, habit, equipment, or other.'),
      key: z
        .string()
        .max(80)
        .optional()
        .describe('Short stable key such as training_time or home_equipment.'),
    }),
    contextSchema: memoryContext,
    execute: async (input, { context }) => {
      const onboarding = await loadOnboardingFacts(context.uid);
      if (
        onboarding?.disorderedEatingHistory &&
        isSensitiveMemoryFact(input.fact)
      ) {
        return {
          saved: false,
          error: 'That detail is not stored for this account.',
        };
      }

      const saved = await rememberUserFact(context.uid, {
        fact: input.fact,
        category: input.category,
        key: input.key,
        source: 'explicit',
      });
      if (!saved.ok) return { saved: false, error: saved.error };
      return { saved: true, fact: saved.fact };
    },
  }),

  forget_memory: tool({
    description:
      'Delete a saved or learned memory when the user asks you to forget it. Match the fact they named. Do not delete unrelated memories.',
    inputSchema: z.object({
      query: z
        .string()
        .min(1)
        .max(280)
        .describe('The memory to forget, using the user\'s words.'),
    }),
    contextSchema: memoryContext,
    execute: async (input, { context }) => {
      const forgotten = await forgetUserFact(context.uid, input.query);
      if (!forgotten.ok) return { forgotten: [], error: forgotten.error };
      return { forgotten: forgotten.forgotten };
    },
  }),

  recall_memory: tool({
    description:
      'Look up what you already know about this user from automatic memory, earlier text chats, and Avatar Mode. Use this when they ask what you know, or when the current question depends on something they told you before that is not already in your notes.',
    inputSchema: z.object({
      query: z
        .string()
        .max(280)
        .optional()
        .describe('What to look up, such as training time or knee pain.'),
    }),
    contextSchema: memoryContext,
    execute: async (input, { context }) => {
      const memory = await loadUserMemory(context.uid, { query: input.query });
      if (!memory) {
        const listed = await listUserMemory(context.uid);
        if (!listed.ok) return { facts: [], episodes: [], historyNotes: [] };
        return listed.memory;
      }
      return {
        facts: memory.facts.map((fact) => ({
          fact: fact.fact,
          category: fact.category,
          source: fact.source,
        })),
        episodes: memory.episodes.map((episode) => ({
          summary: episode.summary,
          mode: episode.mode,
          openLoops: episode.openLoops,
        })),
        historyNotes: memory.historyNotes.map((note) => ({
          snippet: note.snippet,
          mode: note.mode,
        })),
      };
    },
  }),
};

export const MEMORY_TOOLS = [
  'remember_memory',
  'forget_memory',
  'recall_memory',
] as const;
