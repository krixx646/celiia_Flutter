import re

def slugify(text: str) -> str:
    lower = text.lower()
    dashed = re.sub(r'[^a-z0-9]+', '-', lower)
    trimmed = re.sub(r'^-+|-+$', '', dashed)
    return re.sub(r'-{2,}', '-', trimmed)

steps = [
    "Warm-up Jog in Place",
    "Push-ups",
    "Lunges",
    "Plank Hold",
    "Tricep Dips",
    "Glute Bridges",
    "Burpees",
    "Cool Down",
    "Jumping Jacks",
    "High Knees",
    "Arm Circles",
    "Bodyweight Squats",
    "Mountain Climbers",
    "Cool Down Stretch"
]

for s in steps:
    print(f"'{s}' -> slug: '{slugify(s)}'")
