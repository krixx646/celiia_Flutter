import assert from 'node:assert/strict';
import test from 'node:test';
import { exerciseBlockedByInjury } from '../src/lib/celiaAgent/carlosTools';
import {
  consumeRemoteLookupBudget,
  estimateItems,
  genericNameMatch,
  lookupLocalFood,
  matchLocalFoods,
  parseLoggedItem,
  searchLocalFoods,
} from '../src/lib/nutrition/foodLookup';
import { assessFoodTexts, dietConflicts, foodConflicts } from '../src/lib/nutrition/foodSafety';
import { specialistForTool } from '../src/lib/celiaAgent/specialistRouter';

test('local food lookup grounds chicken breast', () => {
  const hit = lookupLocalFood('chicken breast', 150);
  assert.ok(hit);
  assert.equal(hit?.source, 'local');
  assert.equal(hit?.serving.calories, 248);
  assert.ok(searchLocalFoods('arroz').some((food) => food.id === 'white_rice'));
});

test('a dish is not replaced by one of its ingredients', () => {
  // Regression: "chicken salad" used to resolve to plain chicken breast, so a
  // 200 g salad was logged as 330 kcal of chicken with zero carbs.
  assert.equal(lookupLocalFood('chicken salad'), null);
  assert.equal(lookupLocalFood('chicken breast sandwich'), null);
  assert.equal(lookupLocalFood('apple pie'), null);
  assert.equal(lookupLocalFood('rice pudding'), null);
  assert.equal(matchLocalFoods('chicken salad')[0]?.strength, 'partial');
});

test('preparation words still count as a whole-food match', () => {
  assert.ok(lookupLocalFood('grilled chicken'));
  assert.ok(lookupLocalFood('boiled potatoes'));
  assert.ok(lookupLocalFood('greek yogurt'));
});

test('meal estimates add grounded items and report misses', () => {
  const estimate = estimateItems([
    { name: 'egg', servingGrams: 100 },
    { name: 'banana', servingGrams: 100 },
    { name: 'mystery stew', servingGrams: 200 },
  ]);
  assert.equal(estimate.unmatched.includes('mystery stew'), true);
  assert.equal(estimate.totals.calories, 155 + 89);
});

test('an unresolved dish is reported so it cannot be grounded', () => {
  const estimate = estimateItems([{ name: 'chicken salad', servingGrams: 200 }]);
  assert.deepEqual(estimate.unmatched, ['chicken salad']);
  assert.equal(estimate.totals.calories, 0);
});

test('allergy matching expands groups and avoids false positives', () => {
  // "dairy" must catch cheese; the old substring test did not.
  assert.deepEqual(foodConflicts('cheese', ['dairy']), ['dairy']);
  assert.deepEqual(foodConflicts('almond milk', ['nuts']), ['nuts']);
  assert.deepEqual(foodConflicts('peanut butter', ['peanuts']), ['peanuts']);
  assert.deepEqual(foodConflicts('soy sauce', ['soy']), ['soy']);
  // Regression: "egg" used to match "eggplant" and block a safe food.
  assert.deepEqual(foodConflicts('eggplant', ['egg']), []);
  assert.deepEqual(foodConflicts('grilled chicken', ['peanut']), []);
});

test('ingredient text catches an allergen the product name hides', () => {
  const report = assessFoodTexts(
    ['Creamy spread', 'sugar, palm oil, skimmed milk powder, hazelnuts'],
    { foodAllergies: ['dairy'] }
  );
  assert.equal(report.safe, false);
  assert.deepEqual(report.allergyHits, ['dairy']);
});

test('diet pattern is enforced as a hard constraint', () => {
  const vegan = dietConflicts('cheese omelette', 'vegan');
  assert.ok(vegan.includes('dairy'));
  assert.ok(vegan.includes('egg'));
  assert.ok(dietConflicts('chicken breast', 'vegetarian').includes('meat'));
  assert.ok(dietConflicts('salmon', 'vegetarian').includes('fish or seafood'));
  assert.deepEqual(dietConflicts('salmon', 'pescatarian'), []);
  assert.deepEqual(dietConflicts('chicken breast', 'omnivore'), []);
});

test('knee injuries block squat-pattern library moves', () => {
  assert.equal(
    exerciseBlockedByInjury('Bodyweight squat', 'squat', ['knee pain']),
    'knee'
  );
  assert.equal(
    exerciseBlockedByInjury('Glute bridge', 'hinge', ['knee pain']),
    null
  );
});

test('the app own lower-back slug blocks hinge work', () => {
  // Regression: onboarding stores "lower_back", which the old regex missed.
  assert.equal(exerciseBlockedByInjury('Deadlift', 'hinge', ['lower_back']), 'back');
  assert.equal(exerciseBlockedByInjury('Glute bridge', 'hinge', ['lower_back']), 'back');
  // A squat-pattern move does not load the back, so it stays available.
  assert.equal(exerciseBlockedByInjury('Bodyweight squat', 'squat', ['lower_back']), null);
});

test('generic USDA names keep cooking-state words and drop mixed dishes', () => {
  assert.equal(genericNameMatch('quinoa', 'Quinoa, cooked'), true);
  assert.equal(genericNameMatch('nutella', 'Nutella sandwich on wheat bread'), false);
});

test('logged items keep gram servings when the user named them', () => {
  assert.deepEqual(parseLoggedItem('150g chicken breast'), {
    name: 'chicken breast',
    servingGrams: 150,
  });
});

test('remote lookups are capped per user, and uncapped without a user', () => {
  // The USDA quota is shared by the whole deployment, so one user must not be
  // able to spend it all within a single chat turn.
  let allowed = 0;
  for (let i = 0; i < 60; i += 1) {
    if (consumeRemoteLookupBudget('budget-test-user')) allowed += 1;
  }
  assert.equal(allowed, 40);
  assert.equal(consumeRemoteLookupBudget(null), true);
});

test('new specialist tools stay owned by Patricia or Carlos', () => {
  assert.equal(specialistForTool('lookup_food'), 'patricia');
  assert.equal(specialistForTool('get_remaining_macros'), 'patricia');
  assert.equal(specialistForTool('list_safe_exercises'), 'carlos');
  assert.equal(specialistForTool('get_exercise_details'), 'carlos');
});

