"""Adds the onboarding v2 strings to the ARB files.

English is the template and must carry every key. Spanish and French are the
client's launch languages, so they are translated here too; the remaining
locales fall back to English until they are translated, which is how the
existing gaps in app_es.arb already behave.

Run from the repo root:  python tool/add_onboarding_strings.py
"""

import json
from collections import OrderedDict
from pathlib import Path

ARB_DIR = Path("lib/l10n")

# key -> (english, spanish, french)
STRINGS = OrderedDict([
    # Flow chrome.
    ("obStepOf", ("Step {current} of {total}", "Paso {current} de {total}", "Étape {current} sur {total}")),
    ("obBack", ("Back", "Atrás", "Retour")),
    ("obSkip", ("Skip", "Omitir", "Passer")),
    ("obYes", ("Yes", "Sí", "Oui")),
    ("obNo", ("No", "No", "Non")),
    ("obOptional", ("Optional", "Opcional", "Facultatif")),
    ("obAddHint", ("Type and press enter to add", "Escribe y pulsa enter para añadir", "Saisissez puis appuyez sur entrée pour ajouter")),
    ("obFinish", ("Start using Celia", "Empezar a usar Celia", "Commencer avec Celia")),
    ("obAnswerRequired", ("Please answer this to continue", "Responde esto para continuar", "Veuillez répondre pour continuer")),

    # Step 1 — consent.
    ("obConsentTitle", ("Before we start", "Antes de empezar", "Avant de commencer")),
    ("obConsentBody", (
        "Celia builds your nutrition, training and coaching plans from what you tell us here. You can change any answer later in your profile.",
        "Celia crea tus planes de nutrición, entrenamiento y coaching con lo que nos cuentes aquí. Podrás cambiar cualquier respuesta después en tu perfil.",
        "Celia construit vos plans de nutrition, d'entraînement et de coaching à partir de vos réponses. Vous pourrez les modifier plus tard dans votre profil.",
    )),
    ("obDisclaimerTitle", ("Not medical advice", "No es consejo médico", "Ce ne sont pas des conseils médicaux")),
    ("obDisclaimerBody", (
        "Celia is a wellbeing coach, not a doctor. It does not diagnose, treat or prescribe. Speak to a health professional before changing your diet or training if you are pregnant, injured, or managing a medical condition.",
        "Celia es un coach de bienestar, no un médico. No diagnostica, ni trata, ni prescribe. Consulta a un profesional de la salud antes de cambiar tu alimentación o tu entrenamiento si estás embarazada, lesionada o con alguna condición médica.",
        "Celia est un coach de bien-être, pas un médecin. Elle ne diagnostique pas, ne traite pas et ne prescrit pas. Consultez un professionnel de santé avant de modifier votre alimentation ou votre entraînement si vous êtes enceinte, blessé ou suivi pour une pathologie.",
    )),
    ("obAcceptTerms", (
        "I accept the Terms & Conditions and the Privacy Policy",
        "Acepto los Términos y Condiciones y la Política de Privacidad",
        "J'accepte les conditions générales et la politique de confidentialité",
    )),
    ("obAcceptDisclaimer", (
        "I understand Celia does not provide medical advice",
        "Entiendo que Celia no da consejo médico",
        "Je comprends que Celia ne fournit pas de conseils médicaux",
    )),
    ("obConsentRequired", ("Please accept both to continue", "Acepta ambas para continuar", "Acceptez les deux pour continuer")),

    # Step 2 — physical data.
    ("obPhysicalTitle", ("Your body", "Tu cuerpo", "Votre corps")),
    ("obPhysicalBody", (
        "Used to estimate how much energy you burn at rest.",
        "Lo usamos para estimar la energía que gastas en reposo.",
        "Sert à estimer l'énergie que vous brûlez au repos.",
    )),
    ("obBmrTitle", ("Estimated basal metabolism", "Metabolismo basal estimado", "Métabolisme de base estimé")),
    ("obBmrValue", ("{kcal} kcal per day at rest", "{kcal} kcal al día en reposo", "{kcal} kcal par jour au repos")),
    ("obBmrExplainer", (
        "Mifflin–St Jeor formula. Your daily target adds your activity and your goal on top of this.",
        "Fórmula de Mifflin–St Jeor. Tu objetivo diario suma además tu actividad y tu meta.",
        "Formule de Mifflin–St Jeor. Votre objectif quotidien y ajoute votre activité et votre but.",
    )),

    # Step 3 — main goal.
    ("obGoalTitle", ("Your main goal", "Tu objetivo principal", "Votre objectif principal")),
    ("obGoalBody", (
        "This decides whether your plan runs at a deficit, at maintenance, or at a surplus.",
        "Esto decide si tu plan va en déficit, en mantenimiento o en superávit.",
        "Cela détermine si votre plan est en déficit, en maintien ou en surplus.",
    )),
    ("obGoalLoseWeight", ("Lose weight", "Perder peso", "Perdre du poids")),
    ("obGoalGainWeight", ("Gain weight", "Ganar peso", "Prendre du poids")),
    ("obGoalBuildMuscle", ("Build muscle", "Ganar músculo", "Prendre du muscle")),

    # Step 4 — nutrition.
    ("obNutritionTitle", ("Nutrition", "Nutrición", "Nutrition")),
    ("obDietPattern", ("How do you eat?", "¿Cómo comes?", "Comment mangez-vous ?")),
    ("obDietOmnivore", ("No restrictions", "Sin restricciones", "Sans restriction")),
    ("obDietVegetarian", ("Vegetarian", "Vegetariana", "Végétarien")),
    ("obDietVegan", ("Vegan", "Vegana", "Végétalien")),
    ("obDietPescatarian", ("Pescatarian", "Pescetariana", "Pescétarien")),
    ("obIntolerances", ("Intolerances", "Intolerancias", "Intolérances")),
    ("obIntoleranceGluten", ("Gluten / celiac", "Gluten / celiaquía", "Gluten / maladie cœliaque")),
    ("obIntoleranceLactose", ("Lactose", "Lactosa", "Lactose")),
    ("obIntoleranceFructose", ("Fructose", "Fructosa", "Fructose")),
    ("obAllergiesLabel", ("Food allergies", "Alergias alimentarias", "Allergies alimentaires")),
    ("obEatingDisorderQuestion", (
        "Have you ever been treated for an eating disorder?",
        "¿Has recibido tratamiento por un trastorno alimentario?",
        "Avez-vous déjà été suivi pour un trouble alimentaire ?",
    )),
    ("obEatingDisorderWhy", (
        "If yes, Celia keeps your calories at maintenance instead of suggesting a deficit, and avoids weight-focused language.",
        "Si es sí, Celia mantiene tus calorías en mantenimiento en lugar de proponer un déficit, y evita el lenguaje centrado en el peso.",
        "Si oui, Celia maintient vos calories au niveau d'entretien au lieu de proposer un déficit, et évite le langage centré sur le poids.",
    )),
    ("obNutritionMode", ("Who plans your meals?", "¿Quién planifica tus comidas?", "Qui planifie vos repas ?")),
    ("obModeAutomatic", ("Celia plans for me", "Celia lo planifica por mí", "Celia planifie pour moi")),
    ("obModeManual", ("I plan it myself", "Lo planifico yo", "Je planifie moi-même")),
    ("obWaterTarget", ("Daily water target (ml)", "Objetivo diario de agua (ml)", "Objectif d'eau quotidien (ml)")),

    # Step 5 — training.
    ("obTrainingTitle", ("Training", "Entrenamiento", "Entraînement")),
    ("obTrainingLocation", ("Where will you train?", "¿Dónde vas a entrenar?", "Où allez-vous vous entraîner ?")),
    ("obLocationHome", ("At home", "En casa", "À la maison")),
    ("obLocationGym", ("At the gym", "En el gimnasio", "En salle")),
    ("obLocationBoth", ("Both", "Ambos", "Les deux")),
    ("obInjuriesLabel", ("Injuries or areas to avoid", "Lesiones o zonas a evitar", "Blessures ou zones à éviter")),
    ("obInjuryKnee", ("Knee", "Rodilla", "Genou")),
    ("obInjuryLowerBack", ("Lower back", "Lumbares", "Lombaires")),
    ("obInjuryShoulder", ("Shoulder", "Hombro", "Épaule")),
    ("obInjuryNeck", ("Neck", "Cuello", "Nuque")),
    ("obInjuryAnkle", ("Ankle", "Tobillo", "Cheville")),
    ("obInjuryWrist", ("Wrist", "Muñeca", "Poignet")),
    ("obConditionsLabel", ("Medical conditions", "Condiciones médicas", "Problèmes de santé")),
    ("obConditionHypertension", ("High blood pressure", "Hipertensión", "Hypertension")),
    ("obConditionDiabetes", ("Diabetes", "Diabetes", "Diabète")),
    ("obConditionAsthma", ("Asthma", "Asma", "Asthme")),
    ("obConditionHeart", ("Heart condition", "Problema cardíaco", "Problème cardiaque")),
    ("obConditionPregnancy", ("Pregnant or postpartum", "Embarazo o posparto", "Grossesse ou post-partum")),
    ("obFitnessGoalLabel", ("What do you want from training?", "¿Qué buscas en el entrenamiento?", "Qu'attendez-vous de l'entraînement ?")),
    ("obFitnessLoseFat", ("Lose fat", "Perder grasa", "Perdre de la graisse")),
    ("obFitnessStrength", ("Get stronger", "Más fuerza", "Gagner en force")),
    ("obFitnessTone", ("Tone up", "Tonificar", "Me tonifier")),
    ("obFitnessHealth", ("General health", "Salud general", "Santé générale")),
    ("obFitnessTactical", ("Performance", "Rendimiento", "Performance")),
    ("obFitnessCustom", ("Something else", "Otra cosa", "Autre chose")),
    ("obOutcomesLabel", ("What else should Celia work on?", "¿En qué más debe trabajar Celia?", "Sur quoi d'autre Celia doit-elle travailler ?")),
    ("obOutcomeStress", ("Stress", "Estrés", "Stress")),
    ("obOutcomeSleep", ("Sleep", "Sueño", "Sommeil")),
    ("obOutcomeEnergy", ("Energy", "Energía", "Énergie")),
    ("obOutcomeHabits", ("Habits", "Hábitos", "Habitudes")),
    ("obOutcomeConfidence", ("Confidence", "Confianza", "Confiance en soi")),
    ("obIntensityLabel", ("How hard do you want to go?", "¿Con qué intensidad quieres ir?", "À quelle intensité voulez-vous aller ?")),
    ("obIntensityEasy", ("Easy", "Suave", "Facile")),
    ("obIntensityModerate", ("Moderate", "Moderada", "Modérée")),
    ("obIntensityIntense", ("Intense", "Intensa", "Intense")),
    ("obExperienceLabel", ("How much have you trained before?", "¿Cuánto has entrenado antes?", "Quelle est votre expérience ?")),
    ("obExperienceBeginner", ("New to this", "Empiezo ahora", "Je débute")),
    ("obExperienceRegular", ("I train regularly", "Entreno con regularidad", "Je m'entraîne régulièrement")),
    ("obPlanningMode", ("Who plans your workouts?", "¿Quién planifica tus entrenamientos?", "Qui planifie vos séances ?")),
    ("obMinutesPerDay", ("Minutes per session", "Minutos por sesión", "Minutes par séance")),
    ("obMinutesValue", ("{minutes} min", "{minutes} min", "{minutes} min")),
    ("obPreferredTime", ("Preferred time of day", "Hora preferida del día", "Heure préférée")),
    ("obPickTime", ("Pick a time", "Elegir una hora", "Choisir une heure")),

    # Step 6 — life coaching.
    ("obCoachingTitle", ("Life coaching", "Coaching de vida", "Coaching de vie")),
    ("obMoodQuestion", ("How have you been feeling lately?", "¿Cómo te has sentido últimamente?", "Comment vous sentez-vous ces derniers temps ?")),
    ("obMoodGreat", ("Great", "Genial", "Très bien")),
    ("obMoodOkay", ("Okay", "Normal", "Ça va")),
    ("obMoodTired", ("Tired", "Cansado/a", "Fatigué")),
    ("obMoodStressed", ("Stressed", "Estresado/a", "Stressé")),
    ("obMoodLow", ("Low", "Bajo/a de ánimo", "Déprimé")),
    ("obCoachingFocusLabel", ("Anything you would like to work on?", "¿Algo en lo que quieras trabajar?", "Quelque chose sur quoi vous aimeriez travailler ?")),
    ("obCoachingFocusHint", ("A sentence is enough", "Con una frase basta", "Une phrase suffit")),

    # Step 7 — notifications.
    ("obNotificationsTitle", ("Notifications", "Notificaciones", "Notifications")),
    ("obNotificationsBody", (
        "Choose what you want to hear about. You can change this any time.",
        "Elige de qué quieres recibir avisos. Puedes cambiarlo cuando quieras.",
        "Choisissez ce que vous voulez recevoir. Vous pourrez le modifier à tout moment.",
    )),
    ("obNotifyMeals", ("Meal reminders", "Recordatorios de comidas", "Rappels de repas")),
    ("obNotifyWorkouts", ("Workout reminders", "Recordatorios de entrenamiento", "Rappels d'entraînement")),
    ("obNotifyWater", ("Water reminders", "Recordatorios de agua", "Rappels d'hydratation")),
    ("obNotifyProgress", ("Weekly progress", "Progreso semanal", "Progrès hebdomadaire")),
    ("obNotifyCoach", ("Messages from Celia", "Mensajes de Celia", "Messages de Celia")),
    ("obNotificationsPending", (
        "We are saving your choices now. Reminders start arriving when delivery is switched on in a coming update.",
        "Guardamos tus preferencias ahora. Los recordatorios llegarán cuando se active el envío en una próxima actualización.",
        "Nous enregistrons vos choix dès maintenant. Les rappels arriveront lorsque l'envoi sera activé dans une prochaine mise à jour.",
    )),

    # Step 8 — wearables.
    ("obWearablesTitle", ("Connect a wearable", "Conectar un dispositivo", "Connecter un objet connecté")),
    ("obWearablesBody", (
        "Optional. Tell us what you use and we will connect it as soon as support is ready.",
        "Opcional. Dinos qué usas y lo conectaremos en cuanto esté disponible.",
        "Facultatif. Dites-nous ce que vous utilisez et nous le connecterons dès que ce sera prêt.",
    )),
    ("obWearableNone", ("Not now", "Ahora no", "Pas maintenant")),

    # Step 9 — summary.
    ("obSummaryTitle", ("You are all set, {name}", "Todo listo, {name}", "Tout est prêt, {name}")),
    ("obSummaryBody", (
        "This is what Celia will use to plan for you.",
        "Esto es lo que Celia usará para planificar por ti.",
        "Voici ce que Celia utilisera pour vos plans.",
    )),
    ("obSummaryGoal", ("Goal", "Objetivo", "Objectif")),
    ("obSummaryNutrition", ("Nutrition", "Nutrición", "Nutrition")),
    ("obSummaryTraining", ("Training", "Entrenamiento", "Entraînement")),
    ("obSummaryCoaching", ("Coaching", "Coaching", "Coaching")),
    ("obSummaryEditLater", (
        "You can change any of this later in your profile.",
        "Puedes cambiar todo esto después en tu perfil.",
        "Vous pourrez tout modifier plus tard dans votre profil.",
    )),
    ("obFirstRecommendation", ("Your first step today", "Tu primer paso de hoy", "Votre première étape aujourd'hui")),
    ("obRecoCalories", (
        "Aim for about {kcal} kcal today, with {protein} g of protein.",
        "Apunta a unas {kcal} kcal hoy, con {protein} g de proteína.",
        "Visez environ {kcal} kcal aujourd'hui, avec {protein} g de protéines.",
    )),
    ("obRecoTraining", (
        "Do a {minutes} minute session — Celia picks the exercises.",
        "Haz una sesión de {minutes} minutos: Celia elige los ejercicios.",
        "Faites une séance de {minutes} minutes : Celia choisit les exercices.",
    )),
    ("obRecoWater", ("Drink {ml} ml of water.", "Bebe {ml} ml de agua.", "Buvez {ml} ml d'eau.")),
    ("obRecoCheckIn", (
        "Take five minutes to check in with how you feel.",
        "Dedica cinco minutos a revisar cómo te sientes.",
        "Prenez cinq minutes pour faire le point sur votre ressenti.",
    )),
])

# Placeholder types, so gen-l10n formats numbers instead of interpolating raw.
PLACEHOLDERS = {
    "obStepOf": {"current": "int", "total": "int"},
    "obBmrValue": {"kcal": "int"},
    "obMinutesValue": {"minutes": "int"},
    "obSummaryTitle": {"name": "String"},
    "obRecoCalories": {"kcal": "int", "protein": "int"},
    "obRecoTraining": {"minutes": "int"},
    "obRecoWater": {"ml": "int"},
}

LOCALE_INDEX = {"en": 0, "es": 1, "fr": 2}


def main() -> None:
    for locale, index in LOCALE_INDEX.items():
        path = ARB_DIR / f"app_{locale}.arb"
        data = json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=OrderedDict)

        added = 0
        for key, translations in STRINGS.items():
            if key in data:
                continue
            data[key] = translations[index]
            added += 1
            # Placeholder metadata belongs to the template only.
            if locale == "en" and key in PLACEHOLDERS:
                data[f"@{key}"] = OrderedDict([
                    ("placeholders", OrderedDict(
                        (name, OrderedDict([("type", kind)]))
                        for name, kind in PLACEHOLDERS[key].items()
                    ))
                ])

        path.write_text(
            json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        print(f"{path}: +{added} keys")


if __name__ == "__main__":
    main()
