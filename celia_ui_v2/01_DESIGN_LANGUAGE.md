# CELIA — DESIGN LANGUAGE v2
### Art direction: **PRESENCE**
*"Warm voice. Cold instruments."*

**Status:** Round 1 specification · supersedes `DESIGN.md` and `stitch_modern_fitness_design_system/`
**Anchor colours retained:** orange + black (business colours). Everything else is open and has been rebuilt from zero.

---

## 0. The thesis

Celia is not a dashboard you check. She is a presence you train with.

Most fitness apps are built as *containers*: a screen is a stack of boxes, and each box
holds a number. That is why they all look the same — the box is the default unit of
mobile design, and a box has no personality.

This system removes the box entirely. **There are no cards in Celia.** Depth comes from
*light*, not from elevation. Content sits directly on a dark, atmospherically lit space
and is separated by **hairlines**, the way an instrument panel separates readings and the
way a printed page separates columns.

Against that cold, precise structure sits one warm thing: **Celia herself.** A real 3D
figure, rim-lit, breathing, standing in the space. She is the only soft, organic, moving,
unmeasurable element on the screen.

That tension is the whole design: **warm voice, cold instruments.** Every rule below
serves it. When a decision is unclear, ask: *is this instrument, or is this presence?*
Never let anything be neither.

### What this replaces

| Old (generic) | New (PRESENCE) |
|---|---|
| `ColorScheme.fromSeed()` palette | 17 hand-specified tokens, every pair contrast-verified |
| 8 near-black neutrals | 4 steps |
| 7 oranges | 2 (one brand, one data-only) |
| Glassmorphism + `BackdropFilter` | No glass. Light fields + hairlines. |
| Header avatar + greeting + streak pill + bell | A 3-item typographic rail |
| Gradient hero card + CTA | A lit space with a figure in it |
| Bento quick-action grid | A ledger of rows |
| Floating glass pill tab bar | Edge-to-edge typographic index, no icons |
| 145 Material icons | A bespoke 1px drafting glyph set |
| 16 corner radii | 3 |
| 15 font sizes | 8 |

---

## 1. Colour

Four neutral steps. Two oranges. Three data fills. One alarm. That is the entire palette.

```css
/* ── NEUTRAL: a cold void, so warmth reads as emission ───────────── */
--void:        #07080A;   /* L0 canvas. Near-black, neutral. NOT navy. */
--void-1:      #0C0E10;   /* ambient field base, gradient foot */
--surface:     #14171A;   /* L2 Float ONLY. Never a card. */
--surface-2:   #1B1F23;   /* raised inside a Float (input, row) */
--line:        #23282C;   /* hairline, full strength */
--line-soft:   rgba(255,255,255,0.07);  /* hairline, recessive */

/* ── INK: text, verified on every background above ───────────────── */
--ink-100:     #F4F4F2;   /* 18.2 – 15.1 : 1  primary */
--ink-70:      #A9AEB2;   /*  9.0 –  7.4 : 1  secondary */
--ink-45:      #8A8E90;   /*  6.1 –  5.0 : 1  tertiary, labels */
--ink-25:      #6A6E72;   /*  3.9 –  3.2 : 1  DISABLED + ≥18px only */

/* ── EMBER: the business orange. Energy, action, Celia. ──────────── */
--ember:       #FF5A1F;   /*  6.4 –  5.3 : 1 on all four neutrals */
--ember-hot:   #FF9257;   /*  9.1 –  7.5 : 1  gradient cores, glow */
--ember-deep:  #B33A0F;   /*  3.4 : 1  pressed states, ≥24px only */

/* ── MACRO: data fills. NEVER text. NEVER the brand ember. ───────── */
--macro-p:     #FF9257;   /* protein  – warm   (4.9:1 on surface-2) */
--macro-c:     #E6DCCB;   /* carbs    – bone   (12.2:1)             */
--macro-f:     #65809C;   /* fat      – slate  (4.0:1)              */

/* ── SIGNAL: destruction and failure only. One use per screen max. ─ */
--signal:      #FF4D4D;   /*  6.1 –  5.1 : 1 */
```

### Contrast audit — measured, not assumed

| Pair | Ratio | Verdict |
|---|---|---|
| ink-100 on void | 18.19 | ✅ AAA |
| ink-70 on void-1 | 8.64 | ✅ AAA |
| ink-45 on surface-2 | 5.01 | ✅ AA text — tertiary is still readable text |
| ink-25 on surface-2 | 3.23 | ⚠️ disabled + ≥18px only, by rule |
| ember on void | 6.42 | ✅ AA text |
| ember-hot on void | 9.06 | ✅ AAA |
| black on ember (primary button) | 6.42 | ✅ AA text |
| macro-p / c / f on worst bg | 7.50 / 12.21 / 4.04 | ✅ all ≥3.0 (non-text marks) |

### Five colour laws

1. **`--ember` is never a data fill.** It means *"you can touch this"*. Data uses the macro triad. This is what stops the palette collapsing into a single orange blur.
2. **Never white text on ember.** `#FFFFFF` on `#FF5A1F` is 3.12:1 — it fails, and it is the single most generic button in software. Primary buttons are **`#07080A` text on `#FF5A1F`**. Black-on-orange is a decision; white-on-orange is a default.
3. **`--void` is neutral, not navy.** `#0F111A` (old) is a blue. Blue-black is the "SaaS dark mode" tell. Ours has no hue at all, so the orange has nothing to fight.
4. **Max 6% of any screen may be chromatic.** Orange is expensive. Spend it.
5. **Gradients are light, never decoration.** A gradient must originate from a light source (Celia, the ember pool, a glow). No gradient fills on rectangles. No orange→black hero panels.

---

## 2. Typography

Three faces, three jobs, no overlap.

| Face | Role | Why |
|---|---|---|
| **Bricolage Grotesque** | Display — `display`, `headline` | Variable, optical-size aware, with real warmth and oddness in the joints. It is a *voice*, not a surface. No fitness app ships it. |
| **Instrument Sans** | UI — everything textual | A neo-grotesque with quiet character and a tall x-height that survives 12px on a phone in a dark room. Carries the whole interface so the display face stays rare. |
| **IBM Plex Mono** | Numerals — every digit in the product | Tabular by construction, warm for a mono, slightly slab-ish. Gives every metric the authority of a printed readout. |

All three are on Google Fonts and are confirmed present in the project's pinned
`google_fonts` **8.1.0** (`bricolageGrotesque`, `instrumentSans`, `ibmPlexMono`), so this
is implementable in Flutter without shipping font binaries.

> **The one rule:** if a glyph is a *digit*, it is Plex Mono. Without exception — in
> buttons, in prose, in tables, in nav badges. That single constraint is responsible for
> more of the "instrument" feel than any other decision here.

### Scale — 8 steps

| Token | px / lh | Track | Weight | Face | Used for |
|---|---|---|---|---|---|
| `micro` | 10 / 14 | +0.16em | 600 | Instrument | ALL-CAPS eyebrows, units, nav, rail labels |
| `caption` | 12.5 / 18 | +0.01em | 500 | Instrument | timestamps, metadata, helper text |
| `body` | 15 / 22 | 0 | 420 | Instrument | list rows, running text |
| `body-lead` | 17 / 26 | −0.01em | 420 | Instrument | chat messages, lead paragraphs |
| `title` | 20 / 26 | −0.02em | 600 | Instrument | section headers |
| `headline` | 28 / 30 | −0.03em | 620 | Bricolage | screen titles — one per screen |
| `display` | 40 / 40 | −0.035em | 600 | Bricolage | the single big statement |
| `metric` | 44 / 44 | −0.02em | 500 | Plex Mono | the hero numeral |
| `num` | 15 / 20 | +0.02em | 500 | Plex Mono | inline numerals, table cells |

Fluid: below 375px all sizes scale by `0.925`; above 430px they hold. No clamp() above
`display` — the display face is never allowed to get louder than 40px on a phone.

**Tracking is never tightened below −0.035em and never loosened above +0.16em.** Those two
numbers are the outer walls of the system.

---

## 3. Grid, spacing, rhythm

- **Design frame:** 393 × 852 (iPhone 15/16). Verified at 375 × 667 and 412 × 915.
- **Side margin:** 20px — deliberately not 16 (cramped) and not 24 (loose). Tighter margins read as more confident.
- **Content width:** 353px.
- **Column grid:** 6 columns, 8px gutter → column 52.17px. Components snap to column edges; hairlines break the grid and run to the screen edge.
- **Baseline:** 4px. Every text block sits on it.
- **Spacing scale — 8 steps only:** `4 · 8 · 12 · 16 · 24 · 32 · 48 · 64`. Nothing else. No 10, no 14, no 20.

### Vertical rhythm
| Gap | Value |
|---|---|
| Top rail → first content | 32 |
| Between major blocks | 48 |
| Inside a block (row to row) | 12 |
| Label → its content | 8 |
| Bottom of scroll → nav | 24 + safe area |

- **Rail height:** 56 (top), measured from the safe-area inset.
- **Nav height:** 68 + bottom safe area.

---

## 4. Shape

Three radii. That is the entire language.

| Token | Value | Applies to |
|---|---|---|
| `r-0` | **0px** | Hairlines, instrument strips, ledger rows, nav, every full-bleed surface. **This is the default.** |
| `r-1` | **3px** | Chips, tags, the primary button rail. Just enough to stop looking like a bug. |
| `r-2` | **14px** | L2 Float only — sheets, modals, scanner chrome. |
| `full` | 50% | Avatars, and the voice key. Nothing else. |

**Nothing in this app is 16px or 24px rounded.** If a designer working in this system
reaches for 16, they have stopped designing and started defaulting.

---

## 5. Material, depth and light

### Three layers. No fourth.

| Layer | Material | Used for |
|---|---|---|
| **L0 — Void** | `--void` + ambient light field + 2.5% grain | The canvas. Everything lives on it. |
| **L1 — Hairline** | No fill. No box. A 1px `--line` rule, or nothing but spacing. | **90% of all content.** |
| **L2 — Float** | `--surface` fill, 1px `--line` border, `14px` radius, `0 24px 48px rgba(0,0,0,0.55)` | Bottom sheets, modals, and scanner chrome. Nothing else. |

### The light field (this is the signature)

On every screen, L0 carries an ambient field:

1. **Ember pool** — a radial gradient, `--ember-hot` at 8–14% alpha, centred on Celia
   (home) or on the screen's focal metric, fading to transparent by ~62% radius.
2. **Aurora** — two very large elliptical gradients (28% and 40% viewport width), `--ember`
   at 3–5%, drifting on a 40s and 64s loop, offset from each other. Barely perceptible.
   This is what stops the dark from being flat.
3. **Grain** — an SVG turbulence overlay at 2.5% opacity, `mix-blend-mode: overlay`.
   Without grain, large dark gradients band on OLED and look cheap.

### Depth
- **Shadows exist in exactly one place:** L2 Float.
- Everywhere else, hierarchy is created by **light intensity and hairline weight**, never by elevation.
- If you want to make something feel closer, **brighten it or raise its hairline to full `--line`.** Do not add a shadow.

---

## 6. Iconography

Material icons are banned. The app ships a bespoke set.

**Construction spec**
- 24 × 24 box, **20 × 20 live area**, 2px padding.
- **1px stroke**, butted caps, mitre joins, no rounded terminals.
- `currentColor` only. Filled and stroked variants of the same glyph only.
- Rendered at 20px default, 16px in dense rows, 28px when promoted.
- Optical-size aware: at 16px the stroke holds at 1px (never 0.75 — it greys out on OLED).

**The core set to draw (24 glyphs, no more):**
`back` `close` `more` `mic` `mic-live` `camera` `flash` `check` `arrow-up-right`
`play` `pause` `skip` `timer` `flame` `scale` `plate` `scan` `history`
`saved` `timer-add` `bolt` `chevron` `search` `filter`

**Nav has no icons at all** — it is typographic (§7). This is the single most
visible break from every other app on the store.

---

## 7. Motion

### Durations
| Token | ms | Use |
|---|---|---|
| `t-press` | 90 | immediate touch feedback |
| `t-state` | 180 | ticks, toggles, active changes |
| `t-enter` | 260 | elements arriving |
| `t-screen` | 380 | route transitions |
| `t-ambient` | 6000–64000 | breath, drift, pulse loops |

### Easings
```css
--ease-out:    cubic-bezier(0.16, 1, 0.30, 1);   /* everything arriving */
--ease-inout:  cubic-bezier(0.65, 0, 0.35, 1);   /* loops, ambient */
--ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);/* the voice key ONLY */
/* linear is permitted only inside ambient loops */
```

### The six signature motions
1. **Breath** — the ember pool behind Celia scales 1.00 → 1.04 → 1.00 over 6s, `--ease-inout`, infinite. *She is alive; the app is not static.*
2. **Rise** — content enters `translateY(12px) → 0`, opacity 0 → 1, 260ms `--ease-out`, **staggered 40ms per row**. Never all at once.
3. **Tick** — the active nav word gains a 3px `--ember` bar that wipes left→right in 180ms.
4. **Pulse** — while listening: three 1px hairline rings expand 1.0 → 1.8 and fade 0.5 → 0, 1800ms, staggered 600ms, `--ease-out`.
5. **Count** — every `metric` numeral counts up from 0 on first mount, 600ms `--ease-out`. Tabular figures mean **zero layout shift** — the whole point of the mono.
6. **Settle** — sheets: `translateY(24px)` + `blur(8px) → 0`, 320ms `--ease-out`. Exit is 220ms and never blurs.

### Reduced motion
All ambient loops **stop**. Breath, aurora and pulse are removed, not slowed.
Rise becomes opacity-only at 120ms. Count becomes instant. Nothing moves that doesn't
have to.

---

## 8. Voice & copy

Celia speaks. The interface does not.

- Second person, present tense: *"You've got 18 minutes."*
- Numbers are always numerals, never words: *"2 of 4"*, not *"two of four"*.
- No exclamation marks. No emoji. No *"Let's"*. No *"Oops!"*.
- Buttons are verbs in caps: `TALK TO CELIA`, `SCAN A PLATE`, `START`.
- Empty states are one dry sentence, not an illustration.

---

## 9. The nine laws

Break one and the design is generic again.

1. **No cards.** Content sits on the void, separated by hairlines.
2. **No glass. No blur.** A `BackdropFilter` must be semantically a floating layer or it does not exist.
3. **No gradient-filled rectangles.** Light has a source or it isn't there.
4. **No white text on orange.** Black on ember, always.
5. **No Material icons.** Bespoke 1px set only.
6. **No radius other than 0 / 3 / 14 / full.**
7. **No font size outside the 8-step scale.**
8. **Every digit is Plex Mono.** Including in buttons and prose.
9. **Orange ≤ 6% of pixels.** If a screenshot reads as "orange app", it has failed.

---

## 10. Flutter implementation map

| Spec | Flutter |
|---|---|
| Tokens | `ThemeExtension<CeliaTokens>` on `ThemeData` — never a `ColorScheme.fromSeed` |
| `void` scaffold | `Scaffold(backgroundColor: void)` + a `DecoratedBox` light field behind the body |
| Grain | Pre-baked PNG at 2× with `BlendMode.overlay`, `IgnorePointer`, one `RepaintBoundary` |
| Ambient loops | `AnimationController(vsync, duration: 6s)..repeat(reverse: true)` in a **single** `AmbientField` widget — never one controller per screen element |
| Hairlines | Native `Container(height: 1, color: line)` — cheaper and harder-edged than `Divider` |
| Faces | `GoogleFonts.bricolageGrotesque()` / `instrumentSans()` / `ibmPlexMono()` — all three confirmed in google_fonts 8.1.0 |
| Tabular numerals | `fontFeatures: [FontFeature.tabularFigures()]` on every mono style |
| Icon set | One `CeliaIcons` class rendering `CustomPainter` paths — no `flutter_svg` dependency, no asset load |
| Reduced motion | Read `MediaQuery.disableAnimationsOf(context)` once, gate the whole `AmbientField` |
| Corner radii | `const r0 = 0.0, r1 = 3.0, r2 = 14.0` — named constants, so 16 is unwritable |

**Cost note for the client:** the light field and grain are one extra compositing layer
each. Both are static after first paint and should be wrapped in `RepaintBoundary`. The
3D avatar is the only genuinely expensive element and it is already in the codebase
behind a flag. This design is *cheaper* per frame than the current one, which runs a live
`BackdropFilter` inside the tab bar on every screen.
