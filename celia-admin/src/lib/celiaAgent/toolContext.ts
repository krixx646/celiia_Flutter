import { z } from 'zod';

const nutritionTargets = z
  .object({
    dailyCalories: z.number().optional(),
    proteinGrams: z.number().optional(),
    carbsGrams: z.number().optional(),
    fatGrams: z.number().optional(),
  })
  .nullable()
  .optional();

const onboardingFacts = z
  .object({
    foodAllergies: z.array(z.string()).nullable().optional(),
    dietaryConditions: z.array(z.string()).nullable().optional(),
    dietPattern: z.string().nullable().optional(),
    injuries: z.array(z.string()).nullable().optional(),
    medicalConditions: z.array(z.string()).nullable().optional(),
    minutesPerDay: z.number().nullable().optional(),
    experienceLevel: z.string().nullable().optional(),
    availableEquipment: z.array(z.string()).nullable().optional(),
    disorderedEatingHistory: z.boolean().nullable().optional(),
  })
  .nullable()
  .optional();

/**
 * Per-request context handed to every tool by the route via `toolsContext`.
 *
 * `uid` comes from the verified Firebase token, never from the model or the
 * request body — otherwise a user could ask Celia to read someone else's data.
 */
export const userContext = z.object({
  uid: z.string().min(1),
  /**
   * Minutes east of UTC on the user's device (Flutter's
   * `DateTime.now().timeZoneOffset.inMinutes`). Day buckets are computed with
   * this so "today's calories" matches what the app shows, instead of drifting
   * to the server's UTC midnight.
   */
  tzOffsetMinutes: z.number(),
  targets: nutritionTargets,
  onboarding: onboardingFacts,
});

export type CeliaToolContext = {
  uid: string;
  tzOffsetMinutes: number;
  targets?: {
    dailyCalories?: number;
    proteinGrams?: number;
    carbsGrams?: number;
    fatGrams?: number;
  } | null;
  onboarding?: {
    foodAllergies?: string[] | null;
    dietaryConditions?: string[] | null;
    dietPattern?: string | null;
    injuries?: string[] | null;
    medicalConditions?: string[] | null;
    minutesPerDay?: number | null;
    experienceLevel?: string | null;
    availableEquipment?: string[] | null;
    disorderedEatingHistory?: boolean | null;
  } | null;
};
