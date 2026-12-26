import { consumeRateLimit } from '@/lib/rateLimit';
import { FOOD_DATABASE, type FoodReference } from '@/lib/nutrition/foodDatabase';

export type FoodMacros = {
  calories: number;
  proteinGrams: number;
  carbsGrams: number;
  fatGrams: number;
};

export type FoodLookupHit = {
  id: string;
  name: string;
  source: 'local' | 'usda' | 'open_food_facts';
  per100g: FoodMacros;
  servingGrams: number;
  serving: FoodMacros;
  /** Ingredient list when a packaged product provides one. */
  ingredients?: string | null;
  /** Allergen names from the product record, such as "milk" or "gluten". */
  allergens?: string[];
};

function round1(value: number) {
  return Math.round(value * 10) / 10;
}

function scale(food: FoodMacros, servingGrams: number): FoodMacros {
  const factor = servingGrams / 100;
  return {
    calories: Math.round(food.calories * factor),
    proteinGrams: round1(food.proteinGrams * factor),
    carbsGrams: round1(food.carbsGrams * factor),
    fatGrams: round1(food.fatGrams * factor),
  };
}

function fromReference(food: FoodReference, servingGrams: number): FoodLookupHit {
  const per100g = {
    calories: food.caloriesPer100g,
    proteinGrams: food.proteinPer100g,
    carbsGrams: food.carbsPer100g,
    fatGrams: food.fatPer100g,
  };
  return {
    id: food.id,
    name: food.aliases[0] || food.id,
    source: 'local',
    per100g,
    servingGrams,
    serving: scale(per100g, servingGrams),
  };
}

function normalize(value: string) {
  return value
    .toLowerCase()
    .normalize('NFKD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9\s]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

/** "potatoes" and "potato" are the same word when matching a food name. */
function singularToken(token: string): string {
  if (token.length > 3 && token.endsWith('ies')) return `${token.slice(0, -3)}y`;
  if (token.length > 3 && token.endsWith('es')) return token.slice(0, -2);
  if (token.length > 3 && token.endsWith('s') && !token.endsWith('ss')) {
    return token.slice(0, -1);
  }
  return token;
}

/**
 * How well a local row explains the food the user named.
 *
 * `exact` covers the name plus the preparation words the table itself uses
 * ("grilled chicken", "boiled potato"). `partial` means the row is only one
 * ingredient of a bigger dish ("chicken" inside "chicken salad"), so its
 * macros must not be used as the whole meal's macros.
 */
export type LocalMatch = { food: FoodReference; strength: 'exact' | 'partial' };

function matchStrength(query: string, food: FoodReference): LocalMatch['strength'] | null {
  const queryTokens = normalize(query).split(' ').filter(Boolean).map(singularToken);
  const querySet = new Set(queryTokens);
  let best: LocalMatch['strength'] | null = null;

  for (const alias of food.aliases) {
    const aliasTokens = normalize(alias).split(' ').filter(Boolean).map(singularToken);
    if (aliasTokens.length === 0) continue;

    const leftover = queryTokens.filter((token) => !aliasTokens.includes(token));
    const covered = aliasTokens.every((token) => querySet.has(token));
    if (!covered) continue;

    const significant = leftover.filter((token) => !PREP_WORDS.has(token));
    const strength = significant.length === 0 ? 'exact' : 'partial';
    if (strength === 'exact') return 'exact';
    best = 'partial';
  }

  return best;
}

export function matchLocalFoods(query: string, limit = 5): LocalMatch[] {
  if (!normalize(query)) return [];
  const seen = new Map<string, LocalMatch>();
  for (const food of FOOD_DATABASE) {
    const strength = matchStrength(query, food);
    if (!strength) continue;
    const existing = seen.get(food.id);
    if (!existing || (existing.strength === 'partial' && strength === 'exact')) {
      seen.set(food.id, { food, strength });
    }
  }
  return [...seen.values()]
    .sort((a, b) => (a.strength === b.strength ? 0 : a.strength === 'exact' ? -1 : 1))
    .slice(0, limit);
}

export function searchLocalFoods(query: string, limit = 5): FoodReference[] {
  return matchLocalFoods(query, limit).map((match) => match.food);
}

/**
 * The local row for a food, but only when it explains the whole name.
 * "chicken breast" resolves; "chicken salad" does not, so it is looked up
 * remotely instead of being logged as plain chicken.
 */
export function lookupLocalFood(
  query: string,
  servingGrams = 100
): FoodLookupHit | null {
  const [best] = matchLocalFoods(query, 1);
  return best && best.strength === 'exact'
    ? fromReference(best.food, servingGrams)
    : null;
}

type OffProduct = {
  code?: string;
  product_name?: string;
  nutriments?: Record<string, unknown>;
  ingredients_text?: string;
  allergens_tags?: string[];
};

type UsdaFood = {
  fdcId?: number;
  description?: string;
  dataType?: string;
  ingredients?: string;
  foodNutrients?: Array<{
    nutrientId?: number;
    nutrientNumber?: string;
    value?: number;
  }>;
};

const REMOTE_HEADERS = {
  'User-Agent': 'CeliaFitness/1.2 (celiaboot750@gmail.com)',
  Accept: 'application/json',
};

function offNumber(value: unknown): number | null {
  const parsed = typeof value === 'number' ? value : Number(value);
  return Number.isFinite(parsed) ? parsed : null;
}

async function fetchJson(url: string, init?: RequestInit): Promise<unknown | null> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 4000);
  try {
    const response = await fetch(url, {
      ...init,
      signal: controller.signal,
      headers: { ...REMOTE_HEADERS, ...(init?.headers || {}) },
    });
    const contentType = response.headers.get('content-type') || '';
    if (!response.ok || !contentType.includes('json')) return null;
    return await response.json();
  } catch {
    return null;
  } finally {
    clearTimeout(timer);
  }
}

function fromOpenFoodFacts(
  product: OffProduct,
  query: string,
  servingGrams: number
): FoodLookupHit | null {
  const nutriments = product.nutriments || {};
  const calories =
    offNumber(nutriments['energy-kcal_100g']) ??
    offNumber(nutriments['energy-kcal']);
  if (calories == null) return null;
  const per100g = {
    calories,
    proteinGrams: offNumber(nutriments.proteins_100g) ?? 0,
    carbsGrams: offNumber(nutriments.carbohydrates_100g) ?? 0,
    fatGrams: offNumber(nutriments.fat_100g) ?? 0,
  };
  const name = String(product.product_name || query).trim();
  if (!name) return null;
  const allergens = (product.allergens_tags || [])
    .map((tag) => String(tag).replace(/^[a-z]{2}:/, '').replace(/-/g, ' '))
    .filter(Boolean);
  return {
    id: String(product.code || name),
    name,
    source: 'open_food_facts',
    per100g,
    servingGrams,
    serving: scale(per100g, servingGrams),
    ingredients: product.ingredients_text?.trim() || null,
    allergens,
  };
}

function usdaNutrient(food: UsdaFood, ids: number[], numbers: string[]): number | null {
  for (const nutrient of food.foodNutrients || []) {
    if (
      (nutrient.nutrientId != null && ids.includes(nutrient.nutrientId)) ||
      (nutrient.nutrientNumber != null && numbers.includes(nutrient.nutrientNumber))
    ) {
      return offNumber(nutrient.value);
    }
  }
  return null;
}

function fromUsda(food: UsdaFood, servingGrams: number): FoodLookupHit | null {
  const calories = usdaNutrient(food, [1008], ['208']);
  if (calories == null) return null;
  const per100g = {
    calories,
    proteinGrams: usdaNutrient(food, [1003], ['203']) ?? 0,
    carbsGrams: usdaNutrient(food, [1005], ['205']) ?? 0,
    fatGrams: usdaNutrient(food, [1004], ['204']) ?? 0,
  };
  const name = String(food.description || '').trim();
  if (!name) return null;
  return {
    id: String(food.fdcId || name),
    name,
    source: 'usda',
    per100g,
    servingGrams,
    serving: scale(per100g, servingGrams),
    ingredients: food.ingredients?.trim() || null,
  };
}

async function lookupOffBarcode(
  barcode: string,
  servingGrams: number
): Promise<FoodLookupHit | null> {
  const body = (await fetchJson(
    `https://world.openfoodfacts.org/api/v2/product/${barcode}.json?fields=code,product_name,nutriments,ingredients_text,allergens_tags`
  )) as { product?: OffProduct } | null;
  return body?.product ? fromOpenFoodFacts(body.product, barcode, servingGrams) : null;
}

async function searchUsdaFoods(
  query: string,
  servingGrams: number,
  dataType: string[]
): Promise<FoodLookupHit[]> {
  const apiKey = process.env.USDA_FDC_API_KEY || 'DEMO_KEY';
  const body = (await fetchJson(
    `https://api.nal.usda.gov/fdc/v1/foods/search?api_key=${encodeURIComponent(apiKey)}`,
    {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ query, pageSize: 5, dataType }),
    }
  )) as { foods?: UsdaFood[] } | null;
  return (body?.foods || [])
    .map((food) => fromUsda(food, servingGrams))
    .filter((hit): hit is FoodLookupHit => hit != null);
}

async function searchOpenFoodFacts(
  query: string,
  servingGrams: number
): Promise<FoodLookupHit[]> {
  const url = new URL('https://search.openfoodfacts.org/search');
  url.searchParams.set('q', query);
  url.searchParams.set('page_size', '5');
  url.searchParams.set('fields', 'code,product_name,nutriments,ingredients_text,allergens_tags');
  const body = (await fetchJson(url.toString())) as { hits?: OffProduct[] } | null;
  return (body?.hits || [])
    .map((product) => fromOpenFoodFacts(product, query, servingGrams))
    .filter((hit): hit is FoodLookupHit => hit != null);
}

function rankHits(query: string, hits: FoodLookupHit[]): FoodLookupHit[] {
  const needle = normalize(query);
  return [...hits].sort((a, b) => {
    const score = (hit: FoodLookupHit) => {
      const name = normalize(hit.name);
      if (name === needle) return 3;
      if (name.includes(needle) || needle.includes(name)) return 2;
      return 1;
    };
    return score(b) - score(a);
  });
}

const PREP_WORDS = new Set([
  'cooked',
  'raw',
  'uncooked',
  'boiled',
  'grilled',
  'baked',
  'canned',
  'dry',
  'fresh',
  'frozen',
  'roasted',
  'steamed',
  'fat',
  'added',
  'with',
  'without',
  'and',
  'plain',
  'skinless',
  'boneless',
  'lean',
  'whole',
  'low',
  'nonfat',
  'skim',
  'sliced',
  'chopped',
]);

function closeNameMatch(query: string, name: string): boolean {
  const needle = normalize(query);
  const haystack = normalize(name);
  if (!needle || !haystack) return false;
  if (haystack === needle || haystack.startsWith(`${needle} `)) {
    return haystack.split(' ').length <= needle.split(' ').length + 1;
  }
  return false;
}

export function genericNameMatch(query: string, name: string): boolean {
  const queryTokens = normalize(query).split(' ').filter(Boolean);
  const nameTokens = normalize(name).split(' ').filter(Boolean);
  if (queryTokens.length === 0 || nameTokens.length === 0) return false;
  if (!queryTokens.every((token) => nameTokens.includes(token))) return false;
  const extra = nameTokens.filter(
    (token) => !queryTokens.includes(token) && !PREP_WORDS.has(token)
  );
  return extra.length === 0;
}

async function searchRemoteFoods(
  query: string,
  servingGrams: number
): Promise<FoodLookupHit[]> {
  const barcode = query.replace(/\s+/g, '');
  if (/^\d{8,14}$/.test(barcode)) {
    const product = await lookupOffBarcode(barcode, servingGrams);
    if (product) return [product];
  }

  const generic = rankHits(
    query,
    (await searchUsdaFoods(query, servingGrams, [
      'Foundation',
      'SR Legacy',
      'Survey (FNDDS)',
    ])).filter((hit) => genericNameMatch(query, hit.name))
  );
  if (generic.length > 0) return generic;

  const packaged = rankHits(query, await searchOpenFoodFacts(query, servingGrams)).filter(
    (hit) => closeNameMatch(query, hit.name) || normalize(hit.name).includes(normalize(query))
  );
  if (packaged.length > 0) return packaged;

  const branded = (await searchUsdaFoods(query, servingGrams, ['Branded'])).filter((hit) =>
    closeNameMatch(query, hit.name)
  );
  return rankHits(query, branded);
}

/**
 * Remote lookups are billed against a quota shared by every user of the
 * deployment (USDA is 1,000/hour per IP), and one chat turn can make several.
 * Two guards keep a single user from starving the rest:
 *  - a short-lived cache, so repeat questions cost nothing
 *  - a per-user budget on cache misses
 */
const REMOTE_CACHE_TTL_MS = 60 * 60 * 1000;
const REMOTE_CACHE_MAX = 500;
const remoteCache = new Map<string, { at: number; hits: FoodLookupHit[] }>();

const REMOTE_BUDGET_WINDOW_MS = 10 * 60 * 1000;
const REMOTE_BUDGET_PER_USER = 40;
const remoteBudget = new Map<string, { count: number; resetAt: number }>();

function cacheKey(query: string, servingGrams: number) {
  return `${normalize(query)}|${servingGrams}`;
}

function readCache(key: string): FoodLookupHit[] | null {
  const entry = remoteCache.get(key);
  if (!entry) return null;
  if (Date.now() - entry.at > REMOTE_CACHE_TTL_MS) {
    remoteCache.delete(key);
    return null;
  }
  return entry.hits;
}

function writeCache(key: string, hits: FoodLookupHit[]) {
  if (remoteCache.size >= REMOTE_CACHE_MAX) {
    const oldest = remoteCache.keys().next().value;
    if (oldest) remoteCache.delete(oldest);
  }
  remoteCache.set(key, { at: Date.now(), hits });
}

/**
 * False once this user has spent their remote-lookup budget for the window.
 * The in-memory check stops one instance immediately. The shared Postgres
 * counter stops the same user across every instance of the deployment.
 */
export function consumeRemoteLookupBudget(budgetKey: string | null | undefined): boolean {
  if (!budgetKey) return true;
  const now = Date.now();
  const current = remoteBudget.get(budgetKey);
  if (!current || now >= current.resetAt) {
    remoteBudget.set(budgetKey, { count: 1, resetAt: now + REMOTE_BUDGET_WINDOW_MS });
    return true;
  }
  if (current.count >= REMOTE_BUDGET_PER_USER) return false;
  current.count += 1;
  return true;
}

/** Local scanner table first, then USDA and Open Food Facts if the food is unknown. */
export async function lookupFoods(
  query: string,
  servingGrams = 100,
  budgetKey?: string | null
): Promise<FoodLookupHit[]> {
  const local = matchLocalFoods(query, 5).map((match) =>
    fromReference(match.food, servingGrams)
  );
  if (local.length > 0) return local;

  const key = cacheKey(query, servingGrams);
  const cached = readCache(key);
  if (cached) return cached;
  if (!consumeRemoteLookupBudget(budgetKey)) return [];
  if (
    budgetKey &&
    !(await consumeRateLimit(
      `food-lookup:${budgetKey}`,
      REMOTE_BUDGET_PER_USER,
      REMOTE_BUDGET_WINDOW_MS
    ))
  ) {
    return [];
  }

  const hits = await searchRemoteFoods(query, servingGrams);
  if (hits.length > 0) writeCache(key, hits);
  return hits;
}

type EstimatedItem = FoodLookupHit & { matched: boolean; name: string };

function unmatchedItem(name: string, servingGrams: number): EstimatedItem {
  return {
    matched: false,
    id: '',
    name,
    source: 'local',
    per100g: { calories: 0, proteinGrams: 0, carbsGrams: 0, fatGrams: 0 },
    servingGrams,
    serving: { calories: 0, proteinGrams: 0, carbsGrams: 0, fatGrams: 0 },
  };
}

function servingFromItem(item: { name: string; servingGrams?: number }) {
  const servingGrams =
    item.servingGrams && item.servingGrams > 0 ? item.servingGrams : 100;
  return servingGrams;
}

function summarizeEstimate(resolved: EstimatedItem[]) {
  const matched = resolved.filter((item) => item.matched);
  const totals = matched.reduce(
    (acc, item) => ({
      calories: acc.calories + item.serving.calories,
      proteinGrams: round1(acc.proteinGrams + item.serving.proteinGrams),
      carbsGrams: round1(acc.carbsGrams + item.serving.carbsGrams),
      fatGrams: round1(acc.fatGrams + item.serving.fatGrams),
    }),
    { calories: 0, proteinGrams: 0, carbsGrams: 0, fatGrams: 0 }
  );

  return {
    items: resolved,
    totals,
    unmatched: resolved.filter((item) => !item.matched).map((item) => item.name),
  };
}

/**
 * Local matches only: synchronous, so it never spends a request on a food the
 * table already knows. Anything it cannot resolve is reported as unmatched and
 * left to the async lookup.
 */
export function estimateItems(
  items: { name: string; servingGrams?: number }[]
): {
  items: EstimatedItem[];
  totals: FoodMacros;
  unmatched: string[];
} {
  const resolved = items.map((item) => {
    const servingGrams = servingFromItem(item);
    const hit = lookupLocalFood(item.name, servingGrams);
    return hit ? { ...hit, matched: true, name: item.name } : unmatchedItem(item.name, servingGrams);
  });
  return summarizeEstimate(resolved);
}

/** Local table first, then USDA and Open Food Facts for foods the scanner table does not know. */
export async function estimateItemsAsync(
  items: { name: string; servingGrams?: number }[],
  budgetKey?: string | null
): Promise<{
  items: EstimatedItem[];
  totals: FoodMacros;
  unmatched: string[];
}> {
  const local = estimateItems(items);
  if (local.unmatched.length === 0) return local;

  const resolved = await Promise.all(
    local.items.map(async (item) => {
      if (item.matched) return item;
      const hits = await lookupFoods(item.name, item.servingGrams, budgetKey);
      const hit = hits[0];
      return hit ? { ...hit, matched: true, name: item.name } : item;
    })
  );
  return summarizeEstimate(resolved);
}

/** Name, ingredients, and allergen tags as one string the safety check can read. */
export function foodEvidence(hit: FoodLookupHit): string {
  return [hit.name, hit.ingredients, ...(hit.allergens || [])]
    .filter((part): part is string => Boolean(part && part.trim()))
    .join(' ');
}

export function parseLoggedItem(name: string): { name: string; servingGrams: number } {
  const match = name.match(/(\d+(?:\.\d+)?)\s*g\b/i);
  const servingGrams = match ? Number(match[1]) : 100;
  const cleaned = name.replace(/(\d+(?:\.\d+)?)\s*g\b/i, '').replace(/\s+/g, ' ').trim();
  return {
    name: cleaned || name,
    servingGrams: servingGrams > 0 ? servingGrams : 100,
  };
}

export {
  allergenWords,
  dietConflicts,
  foodConflicts,
  isDietPattern,
  type DietPattern,
} from '@/lib/nutrition/foodSafety';
