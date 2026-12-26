/**
 * Allergen and diet checks for the food tools.
 *
 * Onboarding stores allergies as free text in the user's own words ("dairy",
 * "nuts", "peanuts"), and intolerances as slugs (gluten, lactose, fructose).
 * Matching those literally against a food name is unsafe in both directions:
 * "dairy" never matches "cheese", and "egg" matches "eggplant". So each entry
 * is expanded to a group of the words that actually appear on a plate, and
 * matched on whole words rather than substrings.
 */

export type DietPattern = 'omnivore' | 'vegetarian' | 'vegan' | 'pescatarian';

type Group = {
  /** Words that name the allergen or its common derivatives. */
  keywords: string[];
};

const ALLERGEN_GROUPS: Record<string, Group> = {
  dairy: {
    keywords: [
      'milk',
      'cheese',
      'cheddar',
      'mozzarella',
      'parmesan',
      'feta',
      'ricotta',
      'butter',
      'ghee',
      'cream',
      'yogurt',
      'yoghurt',
      'kefir',
      'paneer',
      'whey',
      'casein',
      'lactose',
      'custard',
    ],
  },
  egg: {
    keywords: ['egg', 'eggs', 'mayonnaise', 'mayo', 'omelette', 'omelet', 'meringue', 'aioli'],
  },
  peanut: {
    keywords: ['peanut', 'peanuts', 'groundnut', 'groundnuts'],
  },
  nut: {
    keywords: [
      'almond',
      'almonds',
      'cashew',
      'cashews',
      'walnut',
      'walnuts',
      'pecan',
      'pecans',
      'pistachio',
      'pistachios',
      'hazelnut',
      'hazelnuts',
      'macadamia',
      'brazil nut',
      'pine nut',
      'praline',
      'nutella',
    ],
  },
  soy: {
    keywords: ['soy', 'soya', 'tofu', 'tempeh', 'edamame', 'miso', 'soybean', 'soybeans'],
  },
  gluten: {
    keywords: [
      'wheat',
      'bread',
      'pasta',
      'flour',
      'barley',
      'rye',
      'couscous',
      'bulgur',
      'semolina',
      'cracker',
      'crackers',
      'noodle',
      'noodles',
      'seitan',
      'beer',
      'gluten',
    ],
  },
  shellfish: {
    keywords: [
      'shrimp',
      'prawn',
      'prawns',
      'crab',
      'lobster',
      'mussel',
      'mussels',
      'oyster',
      'oysters',
      'clam',
      'clams',
      'scallop',
      'scallops',
      'squid',
      'octopus',
      'shellfish',
    ],
  },
  fish: {
    keywords: [
      'fish',
      'salmon',
      'tuna',
      'cod',
      'tilapia',
      'sardine',
      'sardines',
      'anchovy',
      'anchovies',
      'mackerel',
      'trout',
      'hake',
      'halibut',
      'sea bass',
      'fish sauce',
    ],
  },
  sesame: {
    keywords: ['sesame', 'tahini', 'hummus', 'halva', 'sesame oil'],
  },
  fructose: {
    keywords: [
      'fruit',
      'apple',
      'pear',
      'mango',
      'watermelon',
      'honey',
      'agave',
      'juice',
      'syrup',
      'fig',
      'dates',
    ],
  },
};

/** Words that mean "a form of this group", keyed by the words users type. */
const GROUP_ALIASES: Record<string, string> = {
  dairy: 'dairy',
  milk: 'dairy',
  lactose: 'dairy',
  cheese: 'dairy',
  egg: 'egg',
  eggs: 'egg',
  peanut: 'peanut',
  peanuts: 'peanut',
  groundnut: 'peanut',
  nut: 'nut',
  nuts: 'nut',
  treenut: 'nut',
  'tree nut': 'nut',
  'tree nuts': 'nut',
  almond: 'nut',
  almonds: 'nut',
  cashew: 'nut',
  cashews: 'nut',
  walnut: 'nut',
  walnuts: 'nut',
  soy: 'soy',
  soya: 'soy',
  gluten: 'gluten',
  wheat: 'gluten',
  celiac: 'gluten',
  coeliac: 'gluten',
  shellfish: 'shellfish',
  seafood: 'fish',
  fish: 'fish',
  sesame: 'sesame',
  fructose: 'fructose',
};

const ANIMAL_FLESH = [
  'meat',
  'beef',
  'pork',
  'chicken',
  'turkey',
  'lamb',
  'mutton',
  'goat',
  'duck',
  'bacon',
  'ham',
  'sausage',
  'steak',
  'mince',
  'veal',
  'venison',
  'gelatin',
  'gelatine',
  'liver',
  'burger',
  'hamburger',
  'pepperoni',
  'salami',
  'chorizo',
];

const ANIMAL_SEA = [
  'fish',
  'salmon',
  'tuna',
  'cod',
  'tilapia',
  'sardine',
  'sardines',
  'anchovy',
  'anchovies',
  'mackerel',
  'trout',
  'hake',
  'halibut',
  'shrimp',
  'prawn',
  'prawns',
  'crab',
  'lobster',
  'mussel',
  'mussels',
  'oyster',
  'oysters',
  'clam',
  'clams',
  'scallop',
  'scallops',
  'squid',
  'octopus',
  'seafood',
];

const HONEY = ['honey'];

function tokens(value: string): string[] {
  return value
    .toLowerCase()
    .normalize('NFKD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9\s]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()
    .split(' ')
    .filter(Boolean);
}

function singular(token: string): string {
  if (token.length > 3 && token.endsWith('ies')) return `${token.slice(0, -3)}y`;
  if (token.length > 3 && token.endsWith('es')) return token.slice(0, -2);
  if (token.length > 3 && token.endsWith('s') && !token.endsWith('ss')) {
    return token.slice(0, -1);
  }
  return token;
}

function containsPhrase(haystack: string[], phrase: string[]): boolean {
  if (phrase.length === 0) return false;
  for (let i = 0; i + phrase.length <= haystack.length; i += 1) {
    let all = true;
    for (let j = 0; j < phrase.length; j += 1) {
      if (haystack[i + j] !== phrase[j]) {
        all = false;
        break;
      }
    }
    if (all) return true;
  }
  return false;
}

/** The words that prove a food contains this allergen or intolerance. */
export function allergenWords(entry: string): string[] {
  const normalized = entry.trim().toLowerCase();
  const group = GROUP_ALIASES[normalized] ?? GROUP_ALIASES[singular(normalized)];
  const keywords = group ? ALLERGEN_GROUPS[group]?.keywords ?? [] : [];
  // The user's own word still counts, in case it is not in a known group.
  return [...new Set([...keywords, ...normalized.split(/\s+/).filter(Boolean)])];
}

/**
 * Which of the listed restrictions appear in this food text.
 * Whole-word matching, so "egg" no longer flags "eggplant".
 */
export function foodConflicts(
  text: string,
  blocked: string[] | null | undefined
): string[] {
  if (!blocked?.length) return [];
  const haystack = tokens(text).map(singular);
  return blocked.filter((entry) => {
    const words = allergenWords(entry).map(tokens).filter((w) => w.length > 0);
    return words.some((word) => containsPhrase(haystack, word.map(singular)));
  });
}

/** Diet patterns are a hard constraint too, not just a preference. */
export function dietConflicts(
  text: string,
  dietPattern: string | null | undefined
): string[] {
  const pattern = (dietPattern || '').trim().toLowerCase();
  if (!pattern || pattern === 'omnivore') return [];
  const haystack = tokens(text).map(singular);

  const hits: string[] = [];
  const addIfPresent = (words: string[], label: string) => {
    if (words.some((word) => containsPhrase(haystack, [singular(word)]))) {
      hits.push(label);
    }
  };

  if (pattern === 'vegan') {
    addIfPresent(ANIMAL_FLESH, 'meat');
    addIfPresent(ANIMAL_SEA, 'fish or seafood');
    addIfPresent(ALLERGEN_GROUPS.dairy.keywords, 'dairy');
    addIfPresent(ALLERGEN_GROUPS.egg.keywords, 'egg');
    addIfPresent(HONEY, 'honey');
  } else if (pattern === 'vegetarian') {
    addIfPresent(ANIMAL_FLESH, 'meat');
    addIfPresent(ANIMAL_SEA, 'fish or seafood');
  } else if (pattern === 'pescatarian') {
    addIfPresent(ANIMAL_FLESH, 'meat');
  }

  return [...new Set(hits)];
}

export type FoodRestrictionProfile = {
  foodAllergies?: string[] | null;
  dietaryConditions?: string[] | null;
  dietPattern?: string | null;
};

/** Checks a food name plus any ingredient or allergen text from a lookup. */
export function assessFoodTexts(
  texts: string[],
  profile: FoodRestrictionProfile | null | undefined
) {
  const allergyHits = unique(
    texts.flatMap((text) => foodConflicts(text, profile?.foodAllergies))
  );
  const intoleranceHits = unique(
    texts.flatMap((text) => foodConflicts(text, profile?.dietaryConditions))
  );
  const dietHits = unique(
    texts.flatMap((text) => dietConflicts(text, profile?.dietPattern))
  );
  return {
    allergyHits,
    intoleranceHits,
    dietHits,
    safe: allergyHits.length === 0 && intoleranceHits.length === 0 && dietHits.length === 0,
  };
}

function unique(values: string[]): string[] {
  return [...new Set(values)];
}

export function isDietPattern(value: string | null | undefined): value is DietPattern {
  return (
    value === 'omnivore' ||
    value === 'vegetarian' ||
    value === 'vegan' ||
    value === 'pescatarian'
  );
}
