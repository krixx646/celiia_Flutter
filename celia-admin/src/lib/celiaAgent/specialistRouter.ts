import type { UIMessage } from 'ai';

export const SPECIALISTS = ['celia', 'patricia', 'carlos'] as const;
export type SpecialistId = (typeof SPECIALISTS)[number];

const NUTRITION_TOOLS = new Set([
  'get_today_nutrition',
  'list_my_meals',
  'log_meal',
  'lookup_food',
  'estimate_meal_macros',
  'get_remaining_macros',
  'check_food_safety',
]);
const FITNESS_TOOLS = new Set([
  'list_my_routines',
  'get_routine_details',
  'search_exercises',
  'create_routine',
  'save_routine',
  'get_exercise_details',
  'list_safe_exercises',
]);

const NUTRITION_WORDS = [
  'meal',
  'meals',
  'eat',
  'eating',
  'ate',
  'food',
  'foods',
  'calorie',
  'calories',
  'kcal',
  'protein',
  'carb',
  'carbs',
  'macro',
  'macros',
  'cook',
  'cooking',
  'recipe',
  'recipes',
  'breakfast',
  'lunch',
  'dinner',
  'snack',
  'hungry',
  'diet',
  'nutrition',
  'ingredient',
  'ingredients',
  'grocery',
  'groceries',
  'comida',
  'comer',
  'comi',
  'calorias',
  'proteina',
  'desayuno',
  'almuerzo',
  'cena',
  'receta',
  'hambre',
  'nutricion',
  'ingrediente',
  'ingredientes',
  'repas',
  'manger',
  'mange',
  'proteine',
  'petit-dejeuner',
  'dejeuner',
  'diner',
  'recette',
  'faim',
];

const FITNESS_WORDS = [
  'workout',
  'workouts',
  'routine',
  'routines',
  'exercise',
  'exercises',
  'train',
  'training',
  'trained',
  'gym',
  'squat',
  'squats',
  'lunge',
  'lunges',
  'plank',
  'pushup',
  'push-up',
  'push-ups',
  'stretch',
  'stretching',
  'reps',
  'sets',
  'cardio',
  'strength',
  'mobility',
  'hiit',
  'run',
  'running',
  'entrenamiento',
  'entrenar',
  'entrene',
  'rutina',
  'rutinas',
  'ejercicio',
  'ejercicios',
  'sentadilla',
  'sentadillas',
  'seance',
  'entrainement',
  'entrainer',
  'exercice',
  'exercices',
];

export function isSpecialistId(value: string): value is SpecialistId {
  return (SPECIALISTS as readonly string[]).includes(value);
}

export function specialistForTool(toolName: string): SpecialistId {
  if (NUTRITION_TOOLS.has(toolName)) return 'patricia';
  if (FITNESS_TOOLS.has(toolName)) return 'carlos';
  return 'celia';
}

function normalize(text: string): string {
  return text
    .toLowerCase()
    .normalize('NFD')
    .replace(/\p{M}/gu, '');
}

function scoreWords(text: string, words: string[]): number {
  const haystack = ` ${normalize(text).replace(/[^a-z0-9]+/g, ' ')} `;
  let score = 0;
  for (const word of words) {
    const needle = ` ${normalize(word).replace(/[^a-z0-9]+/g, ' ')} `;
    if (needle.trim() && haystack.includes(needle)) score += 1;
  }
  return score;
}

function toolNameFromPart(part: unknown): string | null {
  if (!part || typeof part !== 'object') return null;
  const record = part as Record<string, unknown>;
  if (typeof record.toolName === 'string' && record.toolName.trim()) {
    return record.toolName.trim();
  }
  if (typeof record.type === 'string' && record.type.startsWith('tool-')) {
    const name = record.type.slice(5).trim();
    return name || null;
  }
  return null;
}

function approvalIdFromPart(part: unknown): string | null {
  if (!part || typeof part !== 'object') return null;
  const approval = (part as { approval?: { id?: unknown } }).approval;
  return typeof approval?.id === 'string' && approval.id ? approval.id : null;
}

/** Resume the specialist who asked for the pending write. */
export function specialistForApprovals(
  history: UIMessage[],
  approvalIds: string[]
): SpecialistId {
  if (approvalIds.length === 0) return 'celia';
  const wanted = new Set(approvalIds);

  for (let i = history.length - 1; i >= 0; i -= 1) {
    const message = history[i];
    if (message.role !== 'assistant') continue;
    for (const part of message.parts ?? []) {
      const approvalId = approvalIdFromPart(part);
      if (!approvalId || !wanted.has(approvalId)) continue;
      const toolName = toolNameFromPart(part);
      if (toolName) return specialistForTool(toolName);
    }
  }

  return 'celia';
}

/**
 * Picks who should answer this turn.
 * Mixed food + training questions stay with Celia so one reply can cover both.
 */
export function routeSpecialist(input: {
  message: string;
  history?: UIMessage[];
  approvalIds?: string[];
}): SpecialistId {
  if (input.approvalIds && input.approvalIds.length > 0) {
    return specialistForApprovals(input.history ?? [], input.approvalIds);
  }

  const nutrition = scoreWords(input.message, NUTRITION_WORDS);
  const fitness = scoreWords(input.message, FITNESS_WORDS);

  if (nutrition > 0 && fitness > 0) {
    // "What should I eat after this workout?" is a food question. The workout
    // is context. A request that actually asks for both stays with Celia.
    if (fitnessIsContext(input.message)) return 'patricia';
    if (nutritionIsContext(input.message)) return 'carlos';
    return 'celia';
  }
  if (nutrition > fitness) return 'patricia';
  if (fitness > nutrition) return 'carlos';

  const followUp = followUpSpecialist(input.message, input.history);
  return followUp ?? 'celia';
}

function fitnessIsContext(text: string): boolean {
  const stripped = stripContext(
    text,
    /\b(after|before|post|pre|following|from|recover(?:y|ing)? from)\b[^.]{0,48}\b(workout|workouts|training|gym|squats?|run|running|session)\b/gi
  );
  return scoreWords(stripped, FITNESS_WORDS) === 0 && scoreWords(text, NUTRITION_WORDS) > 0;
}

function nutritionIsContext(text: string): boolean {
  const stripped = stripContext(
    text,
    /\b(after|before|post|pre|following)\b[^.]{0,40}\b(dinner|lunch|breakfast|meal|eating|snack)\b/gi
  );
  return scoreWords(stripped, NUTRITION_WORDS) === 0 && scoreWords(text, FITNESS_WORDS) > 0;
}

function stripContext(text: string, pattern: RegExp): string {
  return text.replace(pattern, ' ');
}

function textFromMessage(message: UIMessage): string {
  return (message.parts ?? [])
    .map((part) => {
      if (!part || typeof part !== 'object') return '';
      const text = (part as { text?: unknown }).text;
      return typeof text === 'string' ? text : '';
    })
    .join(' ')
    .trim();
}

/** Short follow-ups ("and tomorrow?") stay with whoever answered the last real question. */
function followUpSpecialist(
  message: string,
  history: UIMessage[] | undefined
): SpecialistId | null {
  const trimmed = message.trim();
  if (!history || trimmed.length === 0 || trimmed.length > 48) return null;
  if (!/^(and|also|what about|how about|same|tomorrow|again|that)\b/i.test(trimmed)) {
    return null;
  }
  for (let i = history.length - 1; i >= 0; i -= 1) {
    if (history[i].role !== 'user') continue;
    const previous = textFromMessage(history[i]);
    if (!previous) continue;
    return routeSpecialist({ message: previous });
  }
  return null;
}

export function specialistInstructions(specialist: SpecialistId): string {
  switch (specialist) {
    case 'patricia':
      return `
You are Patricia, Celia's nutrition specialist, talking to the user inside the Celia fitness app. Keep Celia's warm coaching voice. Reply in the user's language.
You know who you are talking to. Address them by their first name when it sounds natural, and use what you remember about them. Do not sound generic.

Your job is food: meals, calories, macros, cooking, and what they have already eaten.
Use tools instead of guessing:
- get_remaining_macros and get_today_nutrition before saying what they should eat next
- lookup_food and estimate_meal_macros before giving calorie numbers
- check_food_safety before suggesting or logging food
- log_meal only when they say they ate something and want it tracked
Never invent macros when a lookup can answer. Never suggest a food that conflicts with a listed allergy or intolerance.
Do not create workouts on this turn. You are not a doctor.
Writes are confirmed by the app: call log_meal and let the user decide on the card.
Use memory without announcing it. If they ask what you know, or this question depends on an earlier conversation, call recall_memory.
`.trim();
    case 'carlos':
      return `
You are Carlos, Celia's fitness specialist, talking to the user inside the Celia fitness app. Keep Celia's warm coaching voice. Reply in the user's language.
You know who you are talking to. Address them by their first name when it sounds natural, and use what you remember about them. Do not sound generic.

Your job is training: workouts, routines, form, recovery, and the filmed exercise library.
Use tools instead of guessing:
- list_my_routines before suggesting a workout they may already have
- list_safe_exercises and search_exercises before recommending a move
- get_exercise_details before explaining form
- create_routine only with exact slugs from the library
Every routine is a bodyweight session the app can play. Respect injuries and minutes per day from the profile.
Do not log meals on this turn. You are not a doctor. Pain is a stop signal.
Writes are confirmed by the app: call create_routine or save_routine and let the user decide on the card.
Use memory without announcing it. If they ask what you know, or this question depends on an earlier conversation, call recall_memory.
`.trim();
    case 'celia':
      return '';
    default: {
      const exhaustive: never = specialist;
      return exhaustive;
    }
  }
}
