export const MAX_MEAL_ITEMS = 25;
export const MAX_MEAL_TITLE_CHARS = 120;
export const MAX_MEAL_NAME_CHARS = 120;
export const MAX_MEAL_NOTES_CHARS = 300;
export const MAX_MEAL_WARNINGS = 10;
export const MAX_MEAL_WARNING_CHARS = 200;
export const MAX_PROVIDER_CHARS = 40;
export const MAX_ITEM_CALORIES = 5000;
export const MAX_ITEM_MACRO_GRAMS = 500;
export const MAX_ITEM_SERVING_GRAMS = 5000;
export const MAX_MEAL_CALORIES = 20000;
export const MAX_MEAL_MACRO_GRAMS = 2000;

export type NormalizedFoodItem = {
  name: string;
  servingGrams: number;
  calories: number;
  proteinGrams: number;
  carbsGrams: number;
  fatGrams: number;
  confidence: number;
  notes: string | null;
  box: Record<string, number> | null;
};

type FoodItemInput = {
  name?: unknown;
  servingGrams?: unknown;
  calories?: unknown;
  proteinGrams?: unknown;
  carbsGrams?: unknown;
  fatGrams?: unknown;
  confidence?: unknown;
  notes?: unknown;
  box?: unknown;
};

export function clampNumber(value: unknown, min: number, max: number, fallback = 0) {
  const number = typeof value === 'number' ? value : Number(value);
  if (!Number.isFinite(number)) return fallback;
  return Math.min(max, Math.max(min, number));
}

function clampText(value: unknown, maxChars: number) {
  return String(value || '')
    .trim()
    .slice(0, maxChars);
}

function normalizeBox(value: unknown): Record<string, number> | null {
  if (!value || typeof value !== 'object') return null;
  const box = value as Record<string, unknown>;
  const x = clampNumber(box.x, 0, 1, Number.NaN);
  const y = clampNumber(box.y, 0, 1, Number.NaN);
  const width = clampNumber(box.width, 0, 1, Number.NaN);
  const height = clampNumber(box.height, 0, 1, Number.NaN);
  if (![x, y, width, height].every(Number.isFinite)) return null;
  return { x, y, width, height };
}

export function normalizeMealItems(items: unknown): NormalizedFoodItem[] {
  if (!Array.isArray(items)) return [];

  return items
    .slice(0, MAX_MEAL_ITEMS)
    .map((entry) => {
      const item = entry && typeof entry === 'object' ? (entry as FoodItemInput) : null;
      const name = clampText(item?.name, MAX_MEAL_NAME_CHARS);
      if (!item || !name) return null;

      return {
        name,
        servingGrams: clampNumber(item.servingGrams, 0, MAX_ITEM_SERVING_GRAMS),
        calories: clampNumber(item.calories, 0, MAX_ITEM_CALORIES),
        proteinGrams: clampNumber(item.proteinGrams, 0, MAX_ITEM_MACRO_GRAMS),
        carbsGrams: clampNumber(item.carbsGrams, 0, MAX_ITEM_MACRO_GRAMS),
        fatGrams: clampNumber(item.fatGrams, 0, MAX_ITEM_MACRO_GRAMS),
        confidence: clampNumber(item.confidence, 0, 1),
        notes: item.notes ? clampText(item.notes, MAX_MEAL_NOTES_CHARS) : null,
        box: normalizeBox(item.box),
      };
    })
    .filter((item): item is NormalizedFoodItem => item !== null);
}

export function totalsFromItems(items: NormalizedFoodItem[]) {
  const totals = items.reduce(
    (sum, item) => ({
      calories: sum.calories + item.calories,
      proteinGrams: sum.proteinGrams + item.proteinGrams,
      carbsGrams: sum.carbsGrams + item.carbsGrams,
      fatGrams: sum.fatGrams + item.fatGrams,
    }),
    { calories: 0, proteinGrams: 0, carbsGrams: 0, fatGrams: 0 }
  );

  return {
    calories: clampNumber(totals.calories, 0, MAX_MEAL_CALORIES),
    proteinGrams: clampNumber(totals.proteinGrams, 0, MAX_MEAL_MACRO_GRAMS),
    carbsGrams: clampNumber(totals.carbsGrams, 0, MAX_MEAL_MACRO_GRAMS),
    fatGrams: clampNumber(totals.fatGrams, 0, MAX_MEAL_MACRO_GRAMS),
  };
}

export function normalizeMealTitle(value: unknown) {
  return clampText(value, MAX_MEAL_TITLE_CHARS) || 'Logged Meal';
}

export function normalizeMealProvider(value: unknown) {
  return clampText(value, MAX_PROVIDER_CHARS) || 'unknown';
}

export function normalizeMealWarnings(value: unknown) {
  if (!Array.isArray(value)) return [];
  return value
    .map((entry) => clampText(entry, MAX_MEAL_WARNING_CHARS))
    .filter(Boolean)
    .slice(0, MAX_MEAL_WARNINGS);
}

export function normalizeLoggedAt(value: unknown) {
  const text = typeof value === 'string' ? value : '';
  const parsed = Date.parse(text);
  if (Number.isNaN(parsed)) return new Date().toISOString();
  const maxFutureMs = 24 * 60 * 60 * 1000;
  if (parsed > Date.now() + maxFutureMs) return new Date().toISOString();
  return new Date(parsed).toISOString();
}

export function averageConfidence(items: NormalizedFoodItem[], fallback: unknown) {
  if (items.length === 0) return clampNumber(fallback, 0, 1);
  const sum = items.reduce((total, item) => total + item.confidence, 0);
  return clampNumber(sum / items.length, 0, 1);
}
