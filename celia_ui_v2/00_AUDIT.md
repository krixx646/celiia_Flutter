# Celia — UI Autopsy & Rebuild Brief
**Round 0 deliverable · evidence-based audit of the shipped UI**
Source of truth: the code in `lib/`, not the intent in `DESIGN.md`.

---

## 1. Verdict

The UI is not badly *executed* — the code is tidy, consistent in style, and
someone cared. It is badly *decided*. It is a competent assembly of the 2021–2024
default mobile template: dark navy + one warm accent, glassmorphism cards, a
gradient hero, a bento quick-action grid, a floating pill tab bar, and the stock
Material icon set. Every one of those choices is a *default*. Nothing in the app
is a decision only Celia could have made.

That is exactly what "screams AI" means: the absence of a distinctive idea is
visible even to someone who can't name it.

---

## 2. The evidence

### 2.1 The palette was not designed — it was generated
`lib/main.dart:93–101` builds the entire colour system with
`ColorScheme.fromSeed()`. That is the Material 3 algorithm choosing the palette,
not a designer. Everything downstream inherits a machine's taste.

Then the code contradicts it anyway. Across `lib/`:

| Token family | Distinct values found | Verdict |
|---|---|---|
| Dark "surface" neutrals | **8** — `0F111A`, `141827`, `171B2A`, `1A1D2D`, `1E2235`, `090909`, `0B0B0B`, `242424` | A system has 3–4 |
| Oranges | **7** — `FF6F00`, `F57C00`, `FFB74D`, `FF7A00`, `FFB954`, `FFB691`, `B75014` | A system has 1–2 |
| Greens | **3** — `4ADE80`, `00E676`, `00E475` | Should be 1 |
| Stowaways | `00D1FF` (cyan), `B794FF` (purple), `FF6B6B` (red), `4285F4` ("Google blue") | Not in the brand at all |

Four colours in the codebase exist in no design document. That is palette drift
in its terminal stage.

### 2.2 No type scale
**15 distinct `fontSize` values** are hard-coded across `lib/`: 10, 11, 12, 13,
14, 15, 16, 17, 18, 20, 22, 24, 26, 28, 30 — plus one-offs at 72/76/88/96.
That is not a scale, it is a series of local decisions. There is no ratio, no
step, no rhythm. `GoogleFonts.urbanistTextTheme()` (`main.dart:127,131`) only
re-skins Material's default text theme with a free Google font — it does not
create hierarchy.

### 2.3 No shape language
**16 distinct corner radii**: 2, 4, 6, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28,
32, 999 — plus 3 dynamic. `16` and `24` fight for the "default" role. When
everything is 16px rounded, nothing is.

### 2.4 The icon set is the phone's default wardrobe
**145 references to `Icons.*`**, 45 distinct glyphs, straight out of Material.
The most-used: `Icons.close`, `Icons.error_outline`, `Icons.play_arrow`,
`Icons.person`, `Icons.fitness_center`. And `Icons.auto_awesome` — the sparkle —
is used 3× as the "AI" affordance. There is no iconography of Celia's own.

### 2.5 The home screen is the template, executed faithfully
`home_screen.dart` in order: avatar + "Good morning" + streak pill + bell row →
full-bleed gradient hero (orange→brown→navy, photo blended `darken`, two
decorative circles at negative offsets, capability badge, 28px headline, 56px
full-width CTA) → Daily Progress card → "Up Next" horizontal carousel → "Quick
Actions" bento grid → 120px spacer for the floating nav.

Every element of that list is the default answer. Read it against any
AI-generated fitness app and it matches to the pixel.

### 2.6 The navigation is the other default
`main_screen.dart:105–124`: a free-floating 64px pill, 32px radius, 24px inset,
`BackdropFilter` blur 12, black shadow at 0.15/20px. Icon + 10px label, active
state = a colour swap. This is the generic "modern" tab bar, and it costs a
`BackdropFilter` per frame to look generic.

### 2.7 The written brief was itself the problem
`DESIGN.md:3` opens: *"Dark-first mobile fitness app with glassmorphism, warm
orange energy accents, and high contrast."* That sentence is a template. It
describes ten thousand apps. A brief with no risk in it cannot produce a design
with no risk in it.

---

## 3. What Stitch produced (and why it made it worse)

`stitch_modern_fitness_design_system/` — Tailwind CDN + Material Symbols + a
`ColorScheme` token dump calling itself "Kinetic Obsidian".

Three of its five screens are the same screen: `home`, `library`, and `profile`
all render the identical hero-card → carousel → grid skeleton. The colour set is
`ColorScheme.fromSeed` output with names attached. `DESIGN.md` inside it is a
procedure, not a point of view — *"Primary Buttons: Stadium-shaped with a Primary
Orange fill. They should feel massive and energetic."*

**Conclusion: Stitch is not the fix. It is the cause.** It generates Material 3
defaults and dresses them in confident prose. Running it again reproduces the
exact failure mode we are trying to escape.

### The tooling decision
| Option | Verdict |
|---|---|
| Google Stitch | ❌ Reproduces M3 defaults. Requires a Google sign-in we don't have. Already tried, already generic. |
| Loveart / Uizard / Visily | ❌ Same class: template libraries + prompt. Login-walled. |
| **Bespoke design-language build** | ✅ Full control of every token, grid line, glyph and ms of motion. No component library to leak defaults. Rendered as real HTML you can view live, then handed over as a Flutter-ready spec. |
| Reference-grounded research | ✅ Feeds the above. Used to *steal structure deliberately*, never to copy a look. |

We are not going to prompt our way to a non-generic design. We are going to
**specify** it, component by component, pixel by pixel, and then draw it.

---

## 4. Assets we are currently wasting

1. **A 3D VRoid Celia** the client already paid to create, plus voice with
   lipsync — hidden behind a developer flag, absent from the design language.
   This is the single most defensible, least copyable asset the product owns.
2. **A camera that reads a plate** — a physical, in-the-world moment, currently
   rendered as another rounded card.
3. **A coach with opinions** — the product's whole premise — presented as a
   generic chat bubble.
4. **18 languages** — zero typographic planning for German length, Arabic RTL,
   or Japanese density.

---

## 5. Falsifiable success criteria

The rebuild is done when all of the following are true:

- [ ] Delete the wordmark and the palette. Can a designer still name the app?
- [ ] Zero `Icons.*` in the new screens. Every glyph is drawn for Celia.
- [ ] ≤ 4 corner radii, ≤ 8 type sizes, ≤ 6 colours, all justified in writing.
- [ ] No `BackdropFilter` anywhere that isn't semantically a floating layer.
- [ ] Home has no hero card, no bento grid, and no gradient — verified by reading
      the layout spec.
- [ ] Every screen states its *one* job in a single sentence before layout begins.
- [ ] Every interactive target ≥ 44×44, every text pair ≥ 4.5:1 contrast, RTL and
      German-length layouts drawn.
- [ ] Motion is specified per component with duration + easing and a
      reduced-motion fallback — not "add a fade".

---

## 6. Next

Pick an art direction (Round 1), then the direction is built out as a complete
design language — tokens, grid, type scale, icon sheet, motion spec — and the
core screens are drawn at full fidelity and stored in this folder for review.
No app code is touched until the client signs off on the drawings.
