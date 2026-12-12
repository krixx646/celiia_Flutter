# Celia — Update on the Big Future Plan (V3)

This is a plain-English summary for you, not a technical document. It describes where the app is heading next, after the version currently live in the stores. Most of it isn't built yet, with two exceptions noted below: **talking to Celia out loud is now working**, and **her animated face is being built right now**.

## What is this, in one sentence?

We've mapped out how to turn Celia from "an app you chat with about workouts and food" into "an app you can talk to out loud, that also knows a specialist for fitness, food, style, travel, and wellbeing" — and we've checked, realistically, what's possible to build and what isn't.

## Is there anything new we'll be paying for?

**Nothing new and mandatory right now.** The plan is built almost entirely around free tools and services. A few honest notes:

- **The AI "thinking" and "talking" costs we already pay (OpenAI, DeepSeek) will go up over time**, simply because the app will be doing more — more conversation, more voice replies, more features. This isn't a new bill, it's our existing bill growing as the app grows. We'll flag it if it becomes noticeable.
- A couple of nice-to-have upgrades exist that **do cost money, but nothing is turned on**: for example, a paid voice-detection tool (roughly $6,000/year) is one option for the "Hey Celia" wake word, but we're starting with a free version first and only paying for the upgrade if the free one isn't good enough. Same logic for a few other small tools — free first, paid only if needed, and we'll ask before committing to any of those.
- If we ever add flight/hotel search, the companies that provide that (Duffel, Kiwi.com) don't charge us anything upfront — they take a small cut only when someone actually books a trip through the app.

**Bottom line: no new recurring cost has been approved or is required to move forward. Anything that would cost real money gets flagged to you before we turn it on.**

## What's actually been built so far

### Talking to Celia out loud — done

You can now hold (or tap) the microphone button in chat, speak your question, and Celia answers out loud. It uses the phone's own built-in speech recognition and voice, so it works in all 18 languages the app supports and **costs nothing per use**. If you type instead of speaking, she stays silent — the phone never talks out loud unprompted.

### Celia's face — in progress, using your VRoid character

We originally planned a simple 2D animated face using a tool called Rive. We've changed course, for two reasons: Rive now requires a paid monthly subscription to actually export a face into the app, and you already have a finished 3D Celia character made in VRoid Studio. So **we're using your VRoid Celia instead**. That means:

- **No subscription, no licence fee.** VRoid Studio is free, your character already exists, and the two pieces of software that display her on the phone (one for Android, one for iPhone) are free and open source.
- **She's a real 3D character, not a cartoon face** — the same Celia you designed, standing in the app, with her mouth moving in time with her voice while she speaks and her eyes blinking while she listens.
- **Where it stands today**: both Android and iPhone can load your character and move her mouth from the words she's speaking (Android uses Google Filament; iPhone uses Apple SceneKit). It's still hidden behind a developer switch, so nobody in the stores sees it until you've checked that the framing and face look right on a real phone.
- **Two honest limitations** we're working through: some of VRoid's stylised "anime shading" doesn't transfer across, so right now she looks slightly flatter than she does inside VRoid Studio; and the automatic hair/clothing bounce from VRoid doesn't transfer either, so that has to be rebuilt or accepted as lost. Neither blocks progress, both affect polish.

The trade-off worth naming: a 3D character is more work than a 2D face would have been. It's real graphics engineering rather than dropping in a ready-made file. We took that on because it uses the character you already paid to design, it looks considerably better, and it removes a recurring bill.

## Two things we looked into and decided NOT to build (and why)

### 1. Smart home control (lights dimming at night, sunrise-style wake-up lighting)

The original vision included Celia controlling smart lights and thermostats — dimming lights at bedtime, simulating a sunrise to wake you up gently.

**Why we're not building this**: it only works for someone who already owns the right kind of smart light bulb or smart thermostat (things like Philips Hue or a smart thermostat). If someone doesn't already own that hardware, there is nothing we can build in the app that would make their normal lamp smart — that's a hardware problem, not something software can fix. Because a large share of users simply won't own this equipment, the amount of extra work needed doesn't match how many people could actually use it. We're setting this aside rather than spending time building a feature most users can't benefit from.

### 2. Direct connection to Garmin smartwatches

The plan involves reading fitness data (heart rate, sleep, steps) from smartwatches. For Apple Watches and most Android watches, this is straightforward and still happening.

For Garmin specifically, **we're not pursuing a direct connection, because Garmin itself isn't accepting new developer requests right now** — they've paused all new applications with no announced date for reopening. This isn't a budget decision; Garmin has simply closed that door to everyone, including large companies, for the time being.

**The good news**: this doesn't mean Garmin users are left out. Most people who own a Garmin watch already have it set up to share their step count, heart rate, and sleep data with Apple Health or Google's health app on their phone. Since we're already reading from those two places, **most Garmin users will likely still get the fitness-tracking features automatically**, just not through a direct Garmin connection. If Garmin reopens their doors in the future, we can revisit a direct connection then.

## What stays exactly the same for existing users

Nothing about the app people already have changes because of this plan. The current screens (routines, nutrition tracking, profile, chat) all stay. This plan describes things we might *add* on top over time — it does not replace or remove anything that works today.
