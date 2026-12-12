# Celia — Client feature backlog (Carlos)

Source: client functional communication specifications (email to Valentín).  
Recorded: 2026-09-14.  
Status: **planning only** — not committed to the current sprint.

**Rule:** monthly work is already scheduled. New items below are parked for **future month allocation**. Do not start community (or this full vision) until a month is assigned.

Related: `CLIENT_UPDATE_CELIA_V3.md` (V3 / avatar / voice plan).

---

## A. Community (extracted — deferred)

### What the client asked for (Section 9)

| Piece | Detail |
|-------|--------|
| **Community channel** | Comments and communication between users |
| **User ↔ coach / Celia chat** | Q&A / resolve questions |
| **Admin → coaching team chat** | Admin messages coaches; coordinate answers to users |
| **Announcements** | Space for important notices |

### Club-exclusive channels (critical)

- App supports **two independent clubs**:
  - **French-speaking** club
  - **Spanish-speaking** club
- Each club has its **own exclusive** communication space, separate from the other.
- Each club **replicates** the full set: community, user↔coach/Celia, admin↔coaches, announcements — in that language.

### Implication for product (when a month is allocated)

- Membership / club affiliation must gate access (FR vs ES vs none).
- Not a single global feed — **two mirrored community stacks**.
- Coach/admin roles and announcement publishing are required, not just peer comments.
- Ties to [clubthefit.org](https://clubthefit.org/) “Communauté privée” for Renaissance Club launch, but **implementation waits for scheduled month**.

### Explicitly out of scope until scheduled

- Building community UI/backend now.
- Building the dual-club channel system now.

---

## B. Full vision backlog (for monthly allocation)

Organize by module. Mark what already exists in the app roughly so planning is honest.

### Legend

- **Done / partial** = already in Celia to some degree  
- **Backlog** = client wants it; not built (or only thin)  
- **Future** = client labeled later / jointly defined  

---

### 1. App structure (3 major modules)

| Item | Status |
|------|--------|
| Nutrition module | Partial (scanner, logging, goals) |
| Exercise / training module | Partial (routines, guided player, clips) |
| Life coaching & meditation module | Backlog (thin / undefined) |

---

### 2. Nutrition

| Item | Status |
|------|--------|
| Onboarding: sex, weight, height, age → BMR | Partial / incomplete vs full onboarding |
| Goal: gain / lose / build muscle | Partial |
| Allergies & intolerances (vegan, vegetarian, celiac, lactose, nuts, shellfish, etc.) | Backlog |
| Eating-disorder / diet-anxiety history flag | Backlog (sensitive — needs careful UX + legal) |
| Auto vs manual nutrition plan mode | Backlog |
| Auto daily water intake recommendation | Backlog |
| Personalized nutrition program (respect allergies + history) | Backlog |
| Calorie counter tied to full profile | Partial |
| Manual user recipes | Backlog |
| Food scanner → recipe matching plan/profile | Partial scanner; recipe generation backlog |

---

### 3. Exercise / physical

| Item | Status |
|------|--------|
| Train location: home / gym | Partial (in chat/routine gen) |
| Injuries & conditions (knee, back, hypertension, diabetes…) | Backlog as structured profile |
| Physical goals (fat loss, strength, tone, fitness, tactical, custom) | Partial |
| Outcome goals (stress, sleep, energy, habits, biohacking, confidence) | Backlog |
| Intensity: easy / moderate / intense | Partial (routine difficulty) |
| Experience: beginner / regular | Partial |
| Auto vs manual planning of days/times | Backlog |
| Time available per day | Partial |
| Daily ask: what time will you train? | Backlog (notifications + flow) |
| Daily ask: usual routine vs Celia special for today | Backlog |

---

### 4. Life coaching

| Item | Status |
|------|--------|
| Current / ongoing mood tracking | Backlog |
| Content from client book database | Backlog (needs content handoff) |
| Further coaching product | Future — define jointly later |

---

### 5. Wearables (future)

| Item | Status |
|------|--------|
| Google Fit / Health Connect / Fitbit / Garmin (etc.) | Future |
| Sleep quality → adapt day’s training intensity | Future |

Note: Garmin direct API was previously flagged as blocked for new developers; Health Connect / Apple Health remain the practical bridge.

---

### 6. Chat memory & context

| Item | Status |
|------|--------|
| Persist day-to-day facts (“left knee hurts”) and reuse in next routines without re-asking | Partial agent tools; durable memory backlog |

---

### 7. Notifications (user-configurable)

| Item | Status |
|------|--------|
| Per-type toggles (anti–notification fatigue) | Backlog |
| Foods still needed for calorie/macro targets | Backlog |
| Over-calorie alert | Backlog |
| Water reminder + manual water log | Backlog |
| Daily / weekly progress summary | Backlog |
| Life coach: daily mood check-in | Backlog |
| Daily training: time + usual vs special routine | Backlog |
| Proactive Celia open if 2 days no water / very low mood | Backlog |

---

### 8. Safety — emergency referral

| Item | Status |
|------|--------|
| Risk keywords in chat → stop workout + call emergency CTA | Backlog |
| Mandatory non-medical disclaimer | Partial / strengthen |

---

### 9. Community & communication

See **Section A** — deferred until a month is allocated.

---

### 10. Widgets

| Item | Status |
|------|--------|
| Home-screen widget: remaining calories + daily progress | Backlog (iOS + Android) |

---

### 11. Support

| Item | Status |
|------|--------|
| Technical support chat (account, payments, password) | Backlog |
| Feedback / bug button feeding improvement loop | Backlog |

---

### 12. Legal

| Item | Status |
|------|--------|
| App is not a medical service — mandatory disclaimer | Strengthen in onboarding + community + coaching |

---

### 13. Onboarding (full 9-step flow)

Client wants a **registration-time** collection of almost all profile data:

1. Welcome + auth + T&Cs / disclaimer  
2. Physical data → BMR  
3. Overall goal  
4. Nutrition preferences / allergies / history / auto vs manual  
5. Exercise preferences (full set)  
6. Life coaching mood + focus  
7. Notification preferences  
8. Optional wearables  
9. Summary + first daily recommendation  

| Item | Status |
|------|--------|
| Full 9-step onboarding as specified | Backlog (current onboarding is lighter) |

---

## C. Suggested month buckets (draft — adjust when scheduling)

Not committed — only a starting partition for planning conversations:

| Month theme (example) | Candidate items |
|----------------------|-----------------|
| **Profile & onboarding — ALLOCATED (current month)** | Steps 1–6 + 9, BMR, allergies, injuries, goals, server-side profile. Plan: `docs/onboarding_v2_plan.md` |
| **Nutrition depth** | Water, auto/manual plans, recipes, scanner→recipe |
| **Training daily loop** | Time-of-day ask, usual vs special routine, intensity prefs |
| **Notifications + proactive Celia** | Toggles, water/calories/mood/training, 2-day proactive |
| **Chat memory & safety** | Durable memory, emergency protocol, disclaimer |
| **Community (FR + ES clubs)** | Section A full stack |
| **Life coaching v1** | Mood tracking + book content |
| **Widgets & support** | Home widget, support chat, feedback |
| **Wearables** | Health Connect / Apple Health first; Garmin if available |

---

## D. Working agreement (for us)

1. Client may keep sending large vision docs — **capture here**, do not expand current sprint.  
2. Community is **recorded and deferred**.  
3. Allocate by month only after Valentín confirms the month’s theme.  
4. Future UI revamp is expected; new features can ship functional first.
