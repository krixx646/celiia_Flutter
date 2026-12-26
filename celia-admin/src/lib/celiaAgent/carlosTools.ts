import { tool } from 'ai';
import { z } from 'zod';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { HOW_TO_CLIP_SOURCE, isWorkoutFriendlyEquipment } from '@/lib/clipSources';
import { userContext } from '@/lib/celiaAgent/toolContext';

type ClipRow = {
  slug?: unknown;
  name_en?: unknown;
  name_es?: unknown;
  pattern?: unknown;
  step_type?: unknown;
  equipment?: unknown;
  default_reps?: unknown;
  default_hold_seconds?: unknown;
  source?: unknown;
};

const KNEE_BLOCK = /\b(squat|jump|lunge jump|pistol)\b/i;
const SHOULDER_BLOCK = /\b(push[- ]?up|pike|handstand|dip|overhead)\b/i;
const BACK_BLOCK = /\b(deadlift|good morning|sit[- ]?up)\b/i;
const WRIST_BLOCK = /\b(push[- ]?up|plank|handstand)\b/i;
const ANKLE_BLOCK = /\b(jump|jumping|hop|lunge jump|squat jump|calf raise)\b/i;
const NECK_BLOCK = /\b(neck|bridge|plank)\b/i;

function injuryText(injuries: string[] | null | undefined): string {
  // Onboarding stores slugs such as "lower_back". Underscores are word
  // characters, so without this the \bback\b test never fires on the app's own
  // lower-back option and hinge work is never blocked.
  return (injuries || [])
    .map((injury) => String(injury).replace(/[_-]+/g, ' '))
    .join(' ')
    .toLowerCase();
}

export function exerciseBlockedByInjury(
  name: string,
  pattern: string | null,
  injuries: string[] | null | undefined
): string | null {
  const text = injuryText(injuries);
  if (!text) return null;
  if (/\bknee/.test(text) && (pattern === 'squat' || KNEE_BLOCK.test(name))) {
    return 'knee';
  }
  if (/\bshoulder/.test(text) && (pattern === 'push' || SHOULDER_BLOCK.test(name))) {
    return 'shoulder';
  }
  // Onboarding stores "lower_back"; the old test only matched "back", so the
  // app's own lower-back option never blocked anything.
  if (/\b(back|spine|lumbar)/.test(text) && (pattern === 'hinge' || BACK_BLOCK.test(name))) {
    return 'back';
  }
  if (/\bwrist/.test(text) && WRIST_BLOCK.test(name)) {
    return 'wrist';
  }
  if (/\b(ankle)\b/.test(text) && ANKLE_BLOCK.test(name)) {
    return 'ankle';
  }
  if (/\bneck\b/.test(text) && NECK_BLOCK.test(name)) {
    return 'neck';
  }
  return null;
}

function serializeClip(row: ClipRow) {
  const equipment = Array.isArray(row.equipment) ? row.equipment.map(String) : [];
  return {
    slug: String(row.slug || ''),
    name: String(row.name_en || 'Exercise'),
    nameEs: row.name_es ? String(row.name_es) : null,
    pattern: row.pattern ? String(row.pattern) : null,
    countedInReps: row.step_type !== 'hold',
    equipment,
    suggestedReps: row.default_reps ?? null,
    suggestedHoldSeconds: row.default_hold_seconds ?? null,
    workoutSafeEquipment: isWorkoutFriendlyEquipment(equipment),
  };
}

export const carlosTools = {
  get_exercise_details: tool({
    description:
      'Look up one exercise in the filmed library by slug or name. Use this before explaining form or putting the move in a routine.',
    inputSchema: z.object({
      slugOrName: z.string().min(1).max(120),
    }),
    execute: async ({ slugOrName }) => {
      const supabase = getSupabaseAdmin();
      const needle = slugOrName.trim();
      const { data, error } = await supabase
        .from('exercise_clips')
        .select(
          'slug,name_en,name_es,pattern,step_type,equipment,default_reps,default_hold_seconds,source'
        )
        .eq('is_active', true)
        .or(`slug.eq.${needle},name_en.ilike.%${needle}%`)
        .limit(8);

      if (error) return { error: 'Could not read exercise', details: error.message };

      const rows = ((data || []) as ClipRow[]).filter(
        (row) => String(row.source || '') !== HOW_TO_CLIP_SOURCE
      );
      if (rows.length === 0) return { found: false, query: needle };

      const exact =
        rows.find((row) => String(row.slug) === needle) ||
        rows.find(
          (row) => String(row.name_en || '').toLowerCase() === needle.toLowerCase()
        ) ||
        rows[0];

      return { found: true, exercise: serializeClip(exact), alternatives: rows.slice(0, 5).map(serializeClip) };
    },
  }),

  list_safe_exercises: tool({
    description:
      "List filmed bodyweight exercises this user can do, filtered by their injuries and optional movement pattern. Use this before building a routine.",
    inputSchema: z.object({
      pattern: z
        .enum(['squat', 'hinge', 'lunge', 'push', 'pull', 'carry', 'core', 'recovery'])
        .optional(),
      limit: z.number().int().min(1).max(30).default(12),
    }),
    contextSchema: userContext,
    execute: async ({ pattern, limit }, { context }) => {
      let builder = getSupabaseAdmin()
        .from('exercise_clips')
        .select(
          'slug,name_en,name_es,pattern,step_type,equipment,default_reps,default_hold_seconds,source'
        )
        .eq('is_active', true)
        .neq('source', HOW_TO_CLIP_SOURCE);

      if (pattern) builder = builder.eq('pattern', pattern);

      const { data, error } = await builder.limit(80);
      if (error) return { error: 'Could not read exercises', details: error.message };

      const injuries = context.onboarding?.injuries || [];
      const allowed = [];
      const blocked = [];

      for (const row of (data || []) as ClipRow[]) {
        const exercise = serializeClip(row);
        if (!exercise.workoutSafeEquipment) continue;
        const reason = exerciseBlockedByInjury(exercise.name, exercise.pattern, injuries);
        if (reason) {
          blocked.push({ ...exercise, blockedBy: reason });
          continue;
        }
        allowed.push(exercise);
      }

      return {
        injuries,
        minutesPerDay: context.onboarding?.minutesPerDay ?? null,
        experienceLevel: context.onboarding?.experienceLevel ?? null,
        exercises: allowed.slice(0, limit),
        blocked: blocked.slice(0, 8),
      };
    },
  }),
};
