import { tool } from 'ai';
import { z } from 'zod';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { userContext } from '@/lib/celiaAgent/toolContext';
import {
  estimateItemsAsync,
  foodEvidence,
  lookupFoods,
} from '@/lib/nutrition/foodLookup';
import { assessFoodTexts } from '@/lib/nutrition/foodSafety';

const MS_PER_DAY = 86_400_000;

function startOfLocalDay(tzOffsetMinutes: number): Date {
  const offsetMs = tzOffsetMinutes * 60_000;
  const shiftedNow = Date.now() + offsetMs;
  const shiftedDayStart = Math.floor(shiftedNow / MS_PER_DAY) * MS_PER_DAY;
  return new Date(shiftedDayStart - offsetMs);
}

function num(value: unknown): number {
  const parsed = typeof value === 'number' ? value : Number(value);
  return Number.isFinite(parsed) ? parsed : 0;
}

function round(value: number) {
  return Math.round(value * 10) / 10;
}

export const patriciaTools = {
  lookup_food: tool({
    description:
      'Look up calories and macros for a food. Uses the app nutrition table first, then USDA FoodData Central, then Open Food Facts. A barcode can be looked up directly. Use this before estimating or logging a meal.',
    inputSchema: z.object({
      query: z
        .string()
        .min(1)
        .max(120)
        .describe('Food name, for example "chicken breast" or "greek yogurt"'),
      servingGrams: z.number().min(1).max(2000).default(100),
    }),
    contextSchema: userContext,
    execute: async ({ query, servingGrams }, { context }) => {
      const hits = await lookupFoods(query, servingGrams, context.uid);
      if (hits.length === 0) {
        return {
          found: false,
          query,
          note: 'No nutrition match. Ask for a clearer food name or a packaged product.',
        };
      }
      return { found: true, query, matches: hits };
    },
  }),

  estimate_meal_macros: tool({
    description:
      'Estimate a meal from named foods and gram servings. Uses the app nutrition table first, then USDA and Open Food Facts for foods that table does not know. Use this before log_meal so the saved numbers are grounded.',
    inputSchema: z.object({
      items: z
        .array(
          z.object({
            name: z.string().min(1).max(120),
            servingGrams: z.number().min(1).max(2000).default(100),
          })
        )
        .min(1)
        .max(12),
    }),
    contextSchema: userContext,
    execute: async ({ items }, { context }) => estimateItemsAsync(items, context.uid),
  }),

  get_remaining_macros: tool({
    description:
      "Today's remaining calories and macros versus the user's daily targets. Use this before saying what they should eat next.",
    inputSchema: z.object({}),
    contextSchema: userContext,
    execute: async (_input, { context }) => {
      const supabase = getSupabaseAdmin();
      const { data, error } = await supabase
        .from('user_meals')
        .select('calories,protein_grams,carbs_grams,fat_grams')
        .eq('user_id', context.uid)
        .gte('logged_at', startOfLocalDay(context.tzOffsetMinutes).toISOString());

      if (error) return { error: 'Could not read meals', details: error.message };

      const eaten = (data || []).reduce(
        (acc, row) => ({
          calories: acc.calories + num(row.calories),
          proteinGrams: acc.proteinGrams + num(row.protein_grams),
          carbsGrams: acc.carbsGrams + num(row.carbs_grams),
          fatGrams: acc.fatGrams + num(row.fat_grams),
        }),
        { calories: 0, proteinGrams: 0, carbsGrams: 0, fatGrams: 0 }
      );

      const targets = context.targets || null;
      const remaining = targets
        ? {
            calories:
              targets.dailyCalories != null
                ? round(targets.dailyCalories - eaten.calories)
                : null,
            proteinGrams:
              targets.proteinGrams != null
                ? round(targets.proteinGrams - eaten.proteinGrams)
                : null,
            carbsGrams:
              targets.carbsGrams != null
                ? round(targets.carbsGrams - eaten.carbsGrams)
                : null,
            fatGrams:
              targets.fatGrams != null ? round(targets.fatGrams - eaten.fatGrams) : null,
          }
        : null;

      return {
        eaten: {
          calories: round(eaten.calories),
          proteinGrams: round(eaten.proteinGrams),
          carbsGrams: round(eaten.carbsGrams),
          fatGrams: round(eaten.fatGrams),
        },
        targets,
        remaining,
        mealsLogged: (data || []).length,
      };
    },
  }),

  check_food_safety: tool({
    description:
      "Check a food or meal against this user's allergies, intolerances, and diet. Use this before suggesting or logging food.",
    inputSchema: z.object({
      food: z.string().min(1).max(120),
    }),
    contextSchema: userContext,
    execute: async ({ food }, { context }) => {
      const hits = await lookupFoods(food, 100, context.uid);
      const report = assessFoodTexts(
        [food, ...hits.slice(0, 2).map(foodEvidence)],
        context.onboarding
      );
      return {
        food,
        checkedIngredients: hits.some((hit) => Boolean(hit.ingredients || hit.allergens?.length)),
        ...report,
        dietPattern: context.onboarding?.dietPattern || null,
      };
    },
  }),
};
