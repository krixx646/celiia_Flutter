import { tool } from 'ai';
import { z } from 'zod';
import { ensureSavedToLibrary, findMatchingRoutine } from '@/lib/routineDedupe';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { HOW_TO_CLIP_SOURCE, isWorkoutFriendlyEquipment } from '@/lib/clipSources';
import { memoryTools } from '@/lib/celiaAgent/memoryTools';
import { carlosTools, exerciseBlockedByInjury } from '@/lib/celiaAgent/carlosTools';
import { patriciaTools } from '@/lib/celiaAgent/patriciaTools';
import {
  userContext,
  type CeliaToolContext,
} from '@/lib/celiaAgent/toolContext';
import type { SpecialistId } from '@/lib/celiaAgent/specialistRouter';
import {
  estimateItemsAsync,
  foodEvidence,
  lookupFoods,
  parseLoggedItem,
} from '@/lib/nutrition/foodLookup';
import { assessFoodTexts } from '@/lib/nutrition/foodSafety';

export type { CeliaToolContext };

const MS_PER_DAY = 86_400_000;

/** The local calendar date (YYYY-MM-DD) that an instant falls on for the user. */
function localDayKey(iso: string, tzOffsetMinutes: number): string {
  const shifted = new Date(iso).getTime() + tzOffsetMinutes * 60_000;
  return new Date(shifted).toISOString().slice(0, 10);
}

/** UTC instant of the user's local midnight, `daysAgo` days back. */
function startOfLocalDay(tzOffsetMinutes: number, daysAgo = 0): Date {
  const offsetMs = tzOffsetMinutes * 60_000;
  const shiftedNow = Date.now() + offsetMs;
  const shiftedDayStart = Math.floor(shiftedNow / MS_PER_DAY) * MS_PER_DAY;
  return new Date(shiftedDayStart - daysAgo * MS_PER_DAY - offsetMs);
}

function round(value: number) {
  return Math.round(value * 10) / 10;
}

type MealRow = {
  title?: unknown;
  calories?: unknown;
  protein_grams?: unknown;
  carbs_grams?: unknown;
  fat_grams?: unknown;
  logged_at?: unknown;
};

function num(value: unknown): number {
  const parsed = typeof value === 'number' ? value : Number(value);
  return Number.isFinite(parsed) ? parsed : 0;
}

type MacroTotals = {
  calories: number;
  proteinGrams: number;
  carbsGrams: number;
  fatGrams: number;
};

function sumMacros(rows: MealRow[]): MacroTotals {
  return rows.reduce<MacroTotals>(
    (acc, row) => ({
      calories: acc.calories + num(row.calories),
      proteinGrams: acc.proteinGrams + num(row.protein_grams),
      carbsGrams: acc.carbsGrams + num(row.carbs_grams),
      fatGrams: acc.fatGrams + num(row.fat_grams),
    }),
    { calories: 0, proteinGrams: 0, carbsGrams: 0, fatGrams: 0 }
  );
}

/** Words a model tends to include that no exercise name ever contains. */
const SEARCH_STOPWORDS = new Set([
  'the', 'and', 'for', 'with', 'without', 'any', 'some', 'best', 'good', 'easy',
  'exercise', 'exercises', 'workout', 'workouts', 'routine', 'routines',
  'move', 'moves', 'movement', 'movements', 'equipment', 'home', 'gym',
]);

/** How many rows to rank before trimming to the caller's limit. */
const CANDIDATE_LIMIT = 200;

function searchTokens(query: string | undefined): string[] {
  return Array.from(
    new Set(
      (query || '')
        .toLowerCase()
        .split(/[^a-z0-9]+/)
        .filter((token) => token.length > 2 && !SEARCH_STOPWORDS.has(token))
    )
  );
}

// Words that carry no meaning in an exercise slug, and so are exactly what a
// model drops or adds when it writes a slug from memory.
const SLUG_FILLER_WORDS = new Set([
  'of',
  'the',
  'with',
  'a',
  'an',
  'and',
  'for',
  'to',
  'on',
  'in',
  'at',
  'by',
  'your',
]);

/** The meaningful words of a slug, order-insensitive. */
function slugFingerprint(slug: string): string {
  return slug
    .toLowerCase()
    .split(/[-_\s]+/)
    .filter((word) => word && !SLUG_FILLER_WORDS.has(word))
    .sort()
    .join('-');
}

type SlugMatch = { slug: string; displayName: string };

/**
 * Celia picks exercises from their display names, so she occasionally writes a
 * slug that is one filler word out ("stretch-reverse-shoulder-standing" for
 * "stretch-of-reverse-shoulder-standing"). Rejecting the whole routine over
 * that wastes a good workout, so match on the meaningful words instead and
 * accept a correction only when exactly one exercise fits.
 *
 * Anything still unmatched comes back with the closest names, so she can fix
 * it herself rather than guessing again.
 */
async function resolveNearMissSlugs(unknown: string[]): Promise<{
  resolved: Map<string, SlugMatch>;
  unresolved: { slug: string; didYouMean: string[] }[];
}> {
  const supabase = getSupabaseAdmin();
  const resolved = new Map<string, SlugMatch>();
  const unresolved: { slug: string; didYouMean: string[] }[] = [];

  const { data, error } = await supabase
    .from('exercise_clips')
    .select('slug,name_en')
    .eq('is_active', true)
    .neq('source', HOW_TO_CLIP_SOURCE)
    .limit(500);

  if (error || !data) {
    return { resolved, unresolved: unknown.map((slug) => ({ slug, didYouMean: [] })) };
  }

  const catalog = data.map((row) => ({
    slug: String(row.slug),
    displayName: String(row.name_en),
  }));

  const byFingerprint = new Map<string, SlugMatch[]>();
  for (const entry of catalog) {
    const key = slugFingerprint(entry.slug);
    const list = byFingerprint.get(key);
    if (list) list.push(entry);
    else byFingerprint.set(key, [entry]);
  }

  for (const slug of unknown) {
    const candidates = byFingerprint.get(slugFingerprint(slug)) || [];
    if (candidates.length === 1) {
      resolved.set(slug, candidates[0]);
      continue;
    }

    // No single match, so offer whichever exercises share the most words.
    const wanted = new Set(slugFingerprint(slug).split('-'));
    const ranked = catalog
      .map((entry) => {
        const words = slugFingerprint(entry.slug).split('-');
        const shared = words.filter((word) => wanted.has(word)).length;
        return { slug: entry.slug, shared };
      })
      .filter((entry) => entry.shared > 0)
      .sort((a, b) => b.shared - a.shared)
      .slice(0, 5)
      .map((entry) => entry.slug);

    unresolved.push({ slug, didYouMean: ranked });
  }

  return { resolved, unresolved };
}

export const celiaTools = {
  ...memoryTools,
  ...patriciaTools,
  ...carlosTools,
  get_my_progress: tool({
    description:
      "The user's current activity: day streak, total workouts completed, how many routines they have saved, and whether they have already worked out or logged a meal today. Use this before giving encouragement or judging whether they are on track.",
    inputSchema: z.object({}),
    contextSchema: userContext,
    execute: async (_input, { context }) => {
      const supabase = getSupabaseAdmin();

      const [{ data: saved }, { data: meals }] = await Promise.all([
        supabase
          .from('user_routines')
          .select('times_completed,last_played_at')
          .eq('user_id', context.uid),
        supabase
          .from('user_meals')
          .select('logged_at')
          .eq('user_id', context.uid)
          .order('logged_at', { ascending: false })
          .limit(400),
      ]);

      const savedRows = saved || [];
      const mealRows = meals || [];

      // Mirrors collectActiveDays() in lib/utils/progress.dart: a day counts as
      // active if the user completed a workout OR logged a meal that day.
      const activeDays = new Set<string>();
      for (const row of savedRows) {
        const played = row.last_played_at;
        if (played) activeDays.add(localDayKey(String(played), context.tzOffsetMinutes));
      }
      for (const row of mealRows) {
        const logged = row.logged_at;
        if (logged) activeDays.add(localDayKey(String(logged), context.tzOffsetMinutes));
      }

      const todayKey = localDayKey(new Date().toISOString(), context.tzOffsetMinutes);
      let streak = 0;
      for (let dayOffset = 0; ; dayOffset += 1) {
        const key = localDayKey(
          startOfLocalDay(context.tzOffsetMinutes, dayOffset).toISOString(),
          context.tzOffsetMinutes
        );
        if (activeDays.has(key)) streak += 1;
        else break;
      }

      const workoutsCompleted = savedRows.reduce(
        (total, row) => total + num(row.times_completed),
        0
      );

      return {
        dayStreak: streak,
        workoutsCompleted,
        savedRoutines: savedRows.length,
        completedWorkoutToday: savedRows.some(
          (row) =>
            row.last_played_at &&
            localDayKey(String(row.last_played_at), context.tzOffsetMinutes) === todayKey
        ),
        loggedMealToday: mealRows.some(
          (row) =>
            row.logged_at &&
            localDayKey(String(row.logged_at), context.tzOffsetMinutes) === todayKey
        ),
      };
    },
  }),

  get_today_nutrition: tool({
    description:
      "What the user has eaten today: total calories and macros plus each meal. Use this before giving any advice about what they should eat next, or when they ask how much they have left.",
    inputSchema: z.object({}),
    contextSchema: userContext,
    execute: async (_input, { context }) => {
      const supabase = getSupabaseAdmin();
      const { data, error } = await supabase
        .from('user_meals')
        .select('title,calories,protein_grams,carbs_grams,fat_grams,logged_at')
        .eq('user_id', context.uid)
        .gte('logged_at', startOfLocalDay(context.tzOffsetMinutes).toISOString())
        .order('logged_at', { ascending: true });

      if (error) return { error: 'Could not read meals', details: error.message };

      const rows = (data || []) as MealRow[];
      const totals = sumMacros(rows);

      return {
        mealsLogged: rows.length,
        totals: {
          calories: round(totals.calories),
          proteinGrams: round(totals.proteinGrams),
          carbsGrams: round(totals.carbsGrams),
          fatGrams: round(totals.fatGrams),
        },
        meals: rows.map((row) => ({
          title: String(row.title || 'Meal'),
          calories: round(num(row.calories)),
          proteinGrams: round(num(row.protein_grams)),
          loggedAt: row.logged_at ? String(row.logged_at) : null,
        })),
      };
    },
  }),

  list_my_meals: tool({
    description:
      'The last few days of logged meals, grouped by day, for spotting eating patterns over time.',
    inputSchema: z.object({
      days: z.number().int().min(1).max(30).default(7),
    }),
    contextSchema: userContext,
    execute: async ({ days }, { context }) => {
      const supabase = getSupabaseAdmin();
      const { data, error } = await supabase
        .from('user_meals')
        .select('title,calories,protein_grams,carbs_grams,fat_grams,logged_at')
        .eq('user_id', context.uid)
        .gte('logged_at', startOfLocalDay(context.tzOffsetMinutes, days - 1).toISOString())
        .order('logged_at', { ascending: true });

      if (error) return { error: 'Could not read meals', details: error.message };

      const byDay = new Map<string, MealRow[]>();
      for (const row of (data || []) as MealRow[]) {
        if (!row.logged_at) continue;
        const key = localDayKey(String(row.logged_at), context.tzOffsetMinutes);
        const list = byDay.get(key) || [];
        list.push(row);
        byDay.set(key, list);
      }

      return {
        days: [...byDay.entries()].map(([date, rows]) => {
          const totals = sumMacros(rows);
          return {
            date,
            mealsLogged: rows.length,
            calories: round(totals.calories),
            proteinGrams: round(totals.proteinGrams),
            titles: rows.map((row) => String(row.title || 'Meal')),
          };
        }),
      };
    },
  }),

  list_my_routines: tool({
    description:
      "The routines saved in the user's library, including how many times they've completed each one. Use this before suggesting a workout, so you can recommend something they already have.",
    inputSchema: z.object({}),
    contextSchema: userContext,
    execute: async (_input, { context }) => {
      const supabase = getSupabaseAdmin();
      const { data, error } = await supabase
        .from('user_routines')
        .select(
          'routine_id,times_completed,last_played_at,is_favorite,' +
            'routines(id,title,description,duration_minutes,difficulty,category,steps)'
        )
        .eq('user_id', context.uid)
        .order('saved_at', { ascending: false })
        .limit(50);

      if (error) return { error: 'Could not read routines', details: error.message };

      // The embedded `routines(...)` select widens the row type, so name the
      // shape we actually asked for.
      type SavedRoutineRow = {
        routine_id: unknown;
        times_completed: unknown;
        last_played_at: unknown;
        is_favorite: unknown;
        routines?: Record<string, unknown> | null;
      };

      return {
        routines: ((data || []) as unknown as SavedRoutineRow[]).map((row) => {
          const routine = row.routines || {};
          const steps = Array.isArray(routine.steps) ? routine.steps : [];
          return {
            routineId: String(routine.id ?? row.routine_id),
            title: String(routine.title ?? 'Routine'),
            durationMinutes: num(routine.duration_minutes),
            difficulty: routine.difficulty ? String(routine.difficulty) : null,
            category: routine.category ? String(routine.category) : null,
            stepCount: steps.length,
            timesCompleted: num(row.times_completed),
            isFavorite: Boolean(row.is_favorite),
            lastPlayedAt: row.last_played_at ? String(row.last_played_at) : null,
          };
        }),
      };
    },
  }),

  get_routine_details: tool({
    description:
      'The full exercise-by-exercise breakdown of one routine. Use this when the user asks what a routine contains or wants to change it.',
    inputSchema: z.object({
      routineId: z.string().min(1),
    }),
    contextSchema: userContext,
    execute: async ({ routineId }, { context }) => {
      const supabase = getSupabaseAdmin();
      const { data, error } = await supabase
        .from('routines')
        .select('id,title,description,duration_minutes,difficulty,category,steps,created_by,is_published')
        .eq('id', routineId)
        .maybeSingle();

      if (error) return { error: 'Could not read routine', details: error.message };
      if (!data) return { error: 'Routine not found' };

      // Private routines belong to whoever generated them.
      if (!data.is_published && data.created_by !== context.uid) {
        return { error: 'Routine not found' };
      }

      const steps = Array.isArray(data.steps) ? data.steps : [];
      return {
        routineId: String(data.id),
        title: String(data.title || 'Routine'),
        description: data.description ? String(data.description) : null,
        durationMinutes: num(data.duration_minutes),
        difficulty: data.difficulty ? String(data.difficulty) : null,
        steps: steps.map((step) => {
          const s = step as Record<string, unknown>;
          return {
            order: num(s.order_index),
            title: String(s.title || 'Exercise'),
            description: s.description ? String(s.description) : null,
            durationSeconds: num(s.duration_seconds),
          };
        }),
      };
    },
  }),

  search_exercises: tool({
    description:
      "Search the app's workout exercise library: the filmed bodyweight clips Celia can demonstrate and coach a user through. Use this to ground any exercise you recommend in something the app can actually play, and to check what exists for a movement before promising it. Each result says whether it is counted in reps or held for time.",
    inputSchema: z.object({
      query: z
        .string()
        .optional()
        .describe(
          'Free text matched word by word against exercise names, so a phrase like "shoulder press" works'
        ),
      pattern: z
        .enum(['squat', 'hinge', 'lunge', 'push', 'pull', 'carry', 'core', 'recovery'])
        .optional()
        .describe('The movement pattern the exercise belongs to'),
      limit: z.number().int().min(1).max(40).default(15),
    }),
    execute: async ({ query, pattern, limit }) => {
      const tokens = searchTokens(query);

      let builder = getSupabaseAdmin()
        .from('exercise_clips')
        .select('slug,name_en,pattern,step_type,equipment,default_reps,default_hold_seconds')
        .eq('is_active', true)
        .neq('source', HOW_TO_CLIP_SOURCE);

      if (pattern) builder = builder.eq('pattern', pattern);
      // Any token is enough to be a candidate; ranking below sorts out how
      // good each hit is. Requiring every token would drop "shoulder
      // mobility", since no exercise name contains the word "mobility".
      if (tokens.length > 0) {
        builder = builder.or(tokens.map((t) => `name_en.ilike.%${t}%`).join(','));
      }

      const { data, error } = await builder.limit(CANDIDATE_LIMIT);
      if (error) return { error: 'Could not search exercises', details: error.message };

      const ranked = (data || [])
        .map((row) => {
          const name = String(row.name_en);
          const haystack = name.toLowerCase();
          const hits = tokens.filter((t) => haystack.includes(t)).length;
          const equipment = Array.isArray(row.equipment) ? row.equipment.map(String) : [];
          return { row, name, hits, equipment };
        })
        .filter((entry) => isWorkoutFriendlyEquipment(entry.equipment))
        // Most query words matched wins; shorter names break ties, which
        // favours "Shoulder press" over "Shoulder press machine seated".
        .sort((a, b) => b.hits - a.hits || a.name.length - b.name.length)
        .slice(0, limit);

      return {
        exercises: ranked.map(({ row, name, equipment }) => ({
          slug: String(row.slug),
          name,
          pattern: row.pattern ? String(row.pattern) : null,
          countedInReps: row.step_type !== 'hold',
          equipment,
          suggestedReps: row.default_reps ?? null,
          suggestedHoldSeconds: row.default_hold_seconds ?? null,
        })),
      };
    },
  }),

  create_routine: tool({
    description:
      "Save a playable workout routine to the user's library. You compose it yourself: look exercises up with search_exercises first, then list them here in the order the user should perform them. Every step must use an exact `exerciseSlug` from those results, because that slug is what the app plays. Call this as soon as you know what to build — the app shows the user the routine and asks them to confirm before it saves, so you do not need to ask their permission yourself.",
    inputSchema: z.object({
      title: z.string().min(3).max(80),
      description: z.string().max(300).optional(),
      difficulty: z.enum(['easy', 'medium', 'hard']).default('medium'),
      category: z
        .enum(['strength', 'cardio', 'flexibility', 'mindfulness', 'dance', 'hiit', 'yoga', 'custom'])
        .default('custom'),
      steps: z
        .array(
          z.object({
            exerciseSlug: z.string().describe('Exact slug from search_exercises'),
            title: z.string().optional().describe('Defaults to the exercise name'),
            coachingCue: z.string().max(200).optional().describe('One short line of form guidance'),
            sets: z
              .number()
              .int()
              .min(1)
              .max(5)
              .default(1)
              .describe('Rounds of this exercise. More for strength work, one for stretches.'),
            reps: z
              .number()
              .int()
              .min(1)
              .max(50)
              .optional()
              .describe(
                'Reps per set, for exercises search_exercises reported as countedInReps. Celia counts these out loud. Leave unset for holds.'
              ),
            holdSeconds: z
              .number()
              .int()
              .min(5)
              .max(600)
              .optional()
              .describe('How long to hold each set, for exercises that are not counted in reps'),
            restSeconds: z
              .number()
              .int()
              .min(0)
              .max(180)
              .default(20)
              .describe(
                'Recovery after each set. Prefer 20 between exercises inside a block of 3, and 40 after every third exercise. Use 0 for stretches.'
              ),
          })
        )
        .min(2)
        .max(30),
      equipment: z.string().optional().describe('e.g. "None" or "Chair"'),
      caloriesBurned: z.number().int().min(0).max(2000).optional(),
      tags: z.array(z.string()).max(6).default([]),
    }),
    contextSchema: userContext,
    execute: async (input, { context }) => {
      const supabase = getSupabaseAdmin();
      const slugs = Array.from(new Set(input.steps.map((s) => s.exerciseSlug)));

      const { data: known, error: lookupError } = await supabase
        .from('exercise_clips')
        .select('slug,name_en,pattern,step_type,clip_seconds,default_reps,default_hold_seconds,poster_url')
        .eq('is_active', true)
        .neq('source', HOW_TO_CLIP_SOURCE)
        .in('slug', slugs);

      if (lookupError) {
        return { created: false, error: 'Could not verify the exercises', details: lookupError.message };
      }

      type ClipFacts = {
        name: string;
        pattern: string | null;
        countedInReps: boolean;
        clipSeconds: number;
        defaultReps: number | null;
        defaultHoldSeconds: number | null;
        posterUrl: string | null;
      };

      const clipBySlug = new Map<string, ClipFacts>(
        (known || []).map((row) => [
          String(row.slug),
          {
            name: String(row.name_en),
            pattern: row.pattern ? String(row.pattern) : null,
            countedInReps: row.step_type !== 'hold',
            clipSeconds: Number(row.clip_seconds) || 3,
            defaultReps: row.default_reps == null ? null : Number(row.default_reps),
            defaultHoldSeconds:
              row.default_hold_seconds == null ? null : Number(row.default_hold_seconds),
            posterUrl: row.poster_url ? String(row.poster_url) : null,
          },
        ])
      );

      // Slugs Celia wrote that don't exist verbatim, mapped to the real ones.
      const corrections = new Map<string, string>();
      const unknown = slugs.filter((slug) => !clipBySlug.has(slug));

      if (unknown.length > 0) {
        const { resolved, unresolved } = await resolveNearMissSlugs(unknown);
        for (const [wrong, match] of resolved) {
          corrections.set(wrong, match.slug);
        }

        if (unresolved.length > 0) {
          // Handing back the bad slugs with near matches lets Celia retry
          // rather than saving a routine with steps the app can't play.
          return {
            created: false,
            error:
              'Some exercises are not in the library. Use one of the suggestions, ' +
              'or search again, then call this tool once more with the whole routine.',
            unknownSlugs: unresolved,
          };
        }

        // The corrected slugs were matched by name, so their timings still
        // need fetching before a prescription can be built from them.
        const corrected = [...corrections.values()];
        if (corrected.length > 0) {
          const { data: extra } = await supabase
            .from('exercise_clips')
            .select('slug,name_en,pattern,step_type,clip_seconds,default_reps,default_hold_seconds,poster_url')
            .neq('source', HOW_TO_CLIP_SOURCE)
            .in('slug', corrected);

          for (const row of extra || []) {
            clipBySlug.set(String(row.slug), {
              name: String(row.name_en),
              pattern: row.pattern ? String(row.pattern) : null,
              countedInReps: row.step_type !== 'hold',
              clipSeconds: Number(row.clip_seconds) || 3,
              defaultReps: row.default_reps == null ? null : Number(row.default_reps),
              defaultHoldSeconds:
                row.default_hold_seconds == null ? null : Number(row.default_hold_seconds),
              posterUrl: row.poster_url ? String(row.poster_url) : null,
            });
          }
        }
      }

      const blocked = [...clipBySlug.values()]
        .map((clip) => {
          const reason = exerciseBlockedByInjury(
            clip.name,
            clip.pattern,
            context.onboarding?.injuries
          );
          return reason ? { name: clip.name, blockedBy: reason } : null;
        })
        .filter((entry): entry is { name: string; blockedBy: string } => entry != null);
      if (blocked.length > 0) {
        return {
          created: false,
          error:
            'Some exercises load an injury this user reported. Replace them with safer library moves, then call this tool again.',
          blocked,
        };
      }

      const steps = input.steps.map((step, index) => {
        const slug = corrections.get(step.exerciseSlug) ?? step.exerciseSlug;
        const clip = clipBySlug.get(slug);

        // The clip decides whether the step is counted or held; Celia only
        // decides how much. Taking her word for it would let a plank be
        // "10 reps", which the player has no way to count.
        const counted = clip?.countedInReps ?? false;
        const reps = counted ? (step.reps ?? clip?.defaultReps ?? 10) : null;
        const durationSeconds = counted
          ? Math.max(1, Math.round((reps ?? 1) * (clip?.clipSeconds ?? 3)))
          : (step.holdSeconds ?? clip?.defaultHoldSeconds ?? 30);

        return {
          id: crypto.randomUUID(),
          title: step.title || clip?.name || 'Exercise',
          description: step.coachingCue || null,
          duration_seconds: durationSeconds,
          video_id: null,
          exercise_slug: slug,
          thumbnail_url: clip?.posterUrl ?? null,
          order_index: index,
          sets: step.sets,
          reps,
          rest_seconds: step.restSeconds,
        };
      });

      // The same sequence twice is the same workout, so point at the one that
      // already exists rather than filling the library with copies of it.
      const existing = await findMatchingRoutine(context.uid, steps);
      if (existing) {
        const savedToLibrary = await ensureSavedToLibrary(context.uid, existing.id);
        return {
          created: false,
          alreadyExists: true,
          routineId: existing.id,
          title: existing.title,
          savedToLibrary,
          message:
            'The user already has this exact sequence, so nothing new was saved. ' +
            'Tell them it already exists and that the card opens the original. ' +
            'Only build another one if they ask for something different.',
        };
      }

      const totalSeconds = steps.reduce((sum, step) => sum + step.duration_seconds, 0);

      const { data: created, error: createError } = await supabase
        .from('routines')
        .insert({
          title: input.title,
          description: input.description || null,
          duration_minutes: Math.max(1, Math.round(totalSeconds / 60)),
          difficulty: input.difficulty,
          category: input.category,
          thumbnail_url: null,
          steps,
          created_by: context.uid,
          is_published: false,
          is_curated: false,
          tags: input.tags,
          calories_burned: input.caloriesBurned ?? null,
          equipment: input.equipment || null,
        })
        .select('id,title,duration_minutes')
        .single();

      if (createError) {
        return { created: false, error: 'Could not save the routine', details: createError.message };
      }

      // Straight into their library, so it survives an app restart.
      const { error: saveError } = await supabase.from('user_routines').insert({
        user_id: context.uid,
        routine_id: created.id,
        saved_at: new Date().toISOString(),
      });

      return {
        created: true,
        routineId: String(created.id),
        title: String(created.title),
        durationMinutes: num(created.duration_minutes),
        stepCount: steps.length,
        savedToLibrary: !saveError,
        exercises: steps.map((step) => step.title),
      };
    },
  }),

  log_meal: tool({
    description:
      "Record a meal against the user's daily nutrition. Look the foods up first. Only call this when they have said they ate something and want it tracked. The app grounds macros from the nutrition table, USDA, or Open Food Facts when every item matches.",
    inputSchema: z.object({
      title: z.string().min(1).max(120),
      calories: z.number().min(0).max(5000),
      proteinGrams: z.number().min(0).max(500).default(0),
      carbsGrams: z.number().min(0).max(1000).default(0),
      fatGrams: z.number().min(0).max(500).default(0),
      items: z.array(z.string().min(1).max(120)).max(20).default([]),
    }),
    contextSchema: userContext,
    execute: async (input, { context }) => {
      const foods = [input.title, ...input.items].slice(0, 8);
      const evidence = (
        await Promise.all(
          foods.map(async (food) => {
            const hits = await lookupFoods(food, 100, context.uid);
            return [food, ...hits.slice(0, 1).map(foodEvidence)];
          })
        )
      ).flat();
      const report = assessFoodTexts(evidence, context.onboarding);
      if (!report.safe) {
        const hits = [
          ...report.allergyHits,
          ...report.intoleranceHits,
          ...report.dietHits,
        ];
        return {
          logged: false,
          error: `This meal conflicts with a listed food restriction: ${hits.join(', ')}`,
        };
      }

      // Grounding only replaces the model's numbers when every item resolved
      // to a whole-food match. A partial match ("chicken" inside "chicken
      // salad") would otherwise save the macros of one ingredient as the meal.
      const grounded =
        input.items.length > 0
          ? await estimateItemsAsync(input.items.map(parseLoggedItem), context.uid)
          : null;
      const useGrounded = Boolean(
        grounded && grounded.unmatched.length === 0 && grounded.items.length > 0
      );
      const calories = useGrounded ? grounded!.totals.calories : input.calories;
      const proteinGrams = useGrounded ? grounded!.totals.proteinGrams : input.proteinGrams;
      const carbsGrams = useGrounded ? grounded!.totals.carbsGrams : input.carbsGrams;
      const fatGrams = useGrounded ? grounded!.totals.fatGrams : input.fatGrams;

      const supabase = getSupabaseAdmin();
      const { data, error } = await supabase
        .from('user_meals')
        .insert({
          user_id: context.uid,
          title: input.title,
          calories,
          protein_grams: proteinGrams,
          carbs_grams: carbsGrams,
          fat_grams: fatGrams,
          // Grounded chat meals are more reliable than a free estimate.
          confidence: useGrounded ? 0.8 : 0.6,
          provider: useGrounded ? 'celia_chat_grounded' : 'celia_chat',
          items: input.items.map((name) => ({ name })),
          warnings: [],
          logged_at: new Date().toISOString(),
        })
        .select('id')
        .single();

      if (error) return { logged: false, error: error.message };
      return {
        logged: true,
        mealId: String(data.id),
        title: input.title,
        calories,
        grounded: useGrounded,
      };
    },
  }),

  save_routine: tool({
    description:
      "Add an existing routine to the user's saved library so it appears on their home screen.",
    inputSchema: z.object({
      routineId: z.string().min(1),
    }),
    contextSchema: userContext,
    execute: async ({ routineId }, { context }) => {
      const supabase = getSupabaseAdmin();

      const { data: existing } = await supabase
        .from('user_routines')
        .select('id')
        .eq('user_id', context.uid)
        .eq('routine_id', routineId)
        .maybeSingle();

      if (existing) return { saved: true, alreadySaved: true };

      const { data: routine } = await supabase
        .from('routines')
        .select('id,is_published,created_by')
        .eq('id', routineId)
        .maybeSingle();
      if (
        !routine ||
        (!routine.is_published && routine.created_by !== context.uid)
      ) {
        return { saved: false, error: 'Routine not found' };
      }

      const { error } = await supabase.from('user_routines').insert({
        user_id: context.uid,
        routine_id: routineId,
        saved_at: new Date().toISOString(),
      });

      if (error) return { saved: false, error: error.message };
      return { saved: true, alreadySaved: false };
    },
  }),
};

/** Tools that change the user's data, and so need explicit confirmation. */
export const WRITE_TOOLS = ['create_routine', 'log_meal', 'save_routine'] as const;

const PATRICIA_TOOLS = {
  remember_memory: celiaTools.remember_memory,
  forget_memory: celiaTools.forget_memory,
  recall_memory: celiaTools.recall_memory,
  get_my_progress: celiaTools.get_my_progress,
  get_today_nutrition: celiaTools.get_today_nutrition,
  list_my_meals: celiaTools.list_my_meals,
  lookup_food: celiaTools.lookup_food,
  estimate_meal_macros: celiaTools.estimate_meal_macros,
  get_remaining_macros: celiaTools.get_remaining_macros,
  check_food_safety: celiaTools.check_food_safety,
  log_meal: celiaTools.log_meal,
};

const CARLOS_TOOLS = {
  remember_memory: celiaTools.remember_memory,
  forget_memory: celiaTools.forget_memory,
  recall_memory: celiaTools.recall_memory,
  get_my_progress: celiaTools.get_my_progress,
  list_my_routines: celiaTools.list_my_routines,
  get_routine_details: celiaTools.get_routine_details,
  search_exercises: celiaTools.search_exercises,
  get_exercise_details: celiaTools.get_exercise_details,
  list_safe_exercises: celiaTools.list_safe_exercises,
  create_routine: celiaTools.create_routine,
  save_routine: celiaTools.save_routine,
};

/** Nutrition tools for Patricia, workout tools for Carlos, everything for Celia. */
export function toolsForSpecialist(specialist: SpecialistId) {
  switch (specialist) {
    case 'patricia':
      return PATRICIA_TOOLS;
    case 'carlos':
      return CARLOS_TOOLS;
    case 'celia':
      return celiaTools;
    default: {
      const exhaustive: never = specialist;
      return exhaustive;
    }
  }
}

export function writeToolsForSpecialist(specialist: SpecialistId) {
  switch (specialist) {
    case 'patricia':
      return ['log_meal'] as const;
    case 'carlos':
      return ['create_routine', 'save_routine'] as const;
    case 'celia':
      return WRITE_TOOLS;
    default: {
      const exhaustive: never = specialist;
      return exhaustive;
    }
  }
}

/**
 * Every tool takes the same context, but `toolsContext` is keyed by tool name.
 * Listing them explicitly rather than generating the map keeps this
 * compiler-checked: adding a tool without wiring its context fails the build.
 */
export function celiaToolsContext(context: CeliaToolContext) {
  return {
    remember_memory: context,
    forget_memory: context,
    recall_memory: context,
    get_my_progress: context,
    get_today_nutrition: context,
    list_my_meals: context,
    lookup_food: context,
    estimate_meal_macros: context,
    get_remaining_macros: context,
    check_food_safety: context,
    list_my_routines: context,
    get_routine_details: context,
    search_exercises: context,
    get_exercise_details: context,
    list_safe_exercises: context,
    create_routine: context,
    log_meal: context,
    save_routine: context,
  };
}

export function toolsContextForSpecialist(
  specialist: SpecialistId,
  context: CeliaToolContext
) {
  const all = celiaToolsContext(context);
  switch (specialist) {
    case 'patricia':
      return {
        remember_memory: all.remember_memory,
        forget_memory: all.forget_memory,
        recall_memory: all.recall_memory,
        get_my_progress: all.get_my_progress,
        get_today_nutrition: all.get_today_nutrition,
        list_my_meals: all.list_my_meals,
        lookup_food: all.lookup_food,
        estimate_meal_macros: all.estimate_meal_macros,
        get_remaining_macros: all.get_remaining_macros,
        check_food_safety: all.check_food_safety,
        log_meal: all.log_meal,
      };
    case 'carlos':
      return {
        remember_memory: all.remember_memory,
        forget_memory: all.forget_memory,
        recall_memory: all.recall_memory,
        get_my_progress: all.get_my_progress,
        list_my_routines: all.list_my_routines,
        get_routine_details: all.get_routine_details,
        search_exercises: all.search_exercises,
        get_exercise_details: all.get_exercise_details,
        list_safe_exercises: all.list_safe_exercises,
        create_routine: all.create_routine,
        save_routine: all.save_routine,
      };
    case 'celia':
      return all;
    default: {
      const exhaustive: never = specialist;
      return exhaustive;
    }
  }
}
