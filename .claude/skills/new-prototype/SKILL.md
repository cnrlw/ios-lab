---
name: new-prototype
description: Turn an idea into a new running prototype in the Lab iOS app — brief, scaffold, build, tests, green CI, report. Use when the user describes something new to try ("make a prototype where…", "new idea:", "try a game that…").
---

# new-prototype

## 1. Name it
PascalCase, short, evocative, letters only (`Signal`, `Breath`, `Orbit`). The id is the lowercase name.

## 2. Scaffold
```
./scripts/new-prototype.sh Name "One sentence: what this explores."
```
Creates `Prototypes/Name/` (BRIEF.md, NamePrototype.swift, NameView.swift) and registers it.

## 3. Write the brief before the code
Fill `Prototypes/Name/BRIEF.md` from the request. Infer what you can; record guesses under
"Open questions" instead of asking. Must have: intent, what you see, behaviour table, the key
moment (with `Motion.*`/`Haptic.*`), the events it logs, done-when.
Commit: `name: brief`.

## 4. Build
- Copy patterns from `Prototypes/Signal/` (custom `ButtonStyle` for press states,
  `.sensoryFeedback`, `recorder.record`).
- Rules go in a Foundation-only model file; test them in `Tests/NameTests.swift` (`@testable import Lab`).
- Games: `SpriteView` / `RealityView` / `TimelineView` + `Canvas` inside `NameView`. See
  `docs/architecture.md` → "Games and other kinds of app".
- Set `Registry.launchID = "name"` so the owner sees it on launch (they can shake to switch back).

## 5. Verify
Push, then `./scripts/ci-status.sh --wait`. Fix until green (see the `ship` skill).

## 6. Report
Use the report block from `AGENTS.md`. "Try on phone" must say exactly what to tap and what
should happen, in plain words.
