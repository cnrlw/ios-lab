# AGENTS.md — Lab

The rulebook for any agent working in this repo. `CLAUDE.md` points here.
Read it fully before the first edit. Then read `docs/decisions.md` and the `BRIEF.md` of the
prototype you are working on.

## What this is

A native iOS app (SwiftUI, iOS 17+, Swift 6) that holds many small prototypes. The owner runs it
on their iPhone from Xcode. Prototypes might become apps, games, or nothing; the architecture
keeps them cheap to start and easy to throw away or graduate.

**The owner wants to be interrupted rarely.** Work long and independently. Make sensible
decisions, write them down (brief, `docs/decisions.md`, or your report), and keep going. Ask only
when a choice is expensive to undo or truly a matter of taste you can't infer from the brief.

## Map

Full picture with a diagram: `docs/architecture.md`.

| Path | What | Rule |
| --- | --- | --- |
| `Prototypes/<Name>/` | One prototype: `BRIEF.md`, `<Name>Prototype.swift`, views, model | Never import another prototype |
| `App/` | Shell: registry, launcher, dev menu, event log screen, services | No prototype logic |
| `App/Registry.swift` | The list of prototypes and `launchID` | Scaffold script edits it; keep the marker line |
| `Kit/Sources/LabCore` | Events, logging, manifest types | Foundation only |
| `Kit/Sources/LabDesign` | Tokens: `Palette`, `Space`, `Motion`, `Haptic`, `PressableStyle` | Change only for all prototypes |
| `Tests/`, `Kit/Tests/` | XCTest | Every model with rules gets tests |
| `project.yml` | Xcode project spec (XcodeGen) | Never commit or hand-edit `*.xcodeproj` |

## Commands

| Command | Where | Does |
| --- | --- | --- |
| `./scripts/new-prototype.sh Name "summary"` | anywhere | Scaffold + register a prototype |
| `./scripts/ci-status.sh --wait` | anywhere with `gh` | Wait for CI on the pushed HEAD; prints errors if red |
| `make test` | Mac | Kit tests + app build + app tests on a simulator (same as CI) |
| `make` | Mac | Regenerate the Xcode project and open it |

**In the cloud there is no Swift compiler.** CI (`.github/workflows/ci.yml`, macOS runner) is your
compiler and test runner. Push your branch, run `./scripts/ci-status.sh --wait`, fix, repeat.
Push small, coherent commits so a red CI points at one change.

## The work loop

1. **Brief first for new things.** New prototype → scaffold it, then fill `BRIEF.md` from the
   request before writing view code (intent, what you see, behaviour, key moment, data, done-when).
   Changing an existing prototype → read its brief; if the change alters intent or behaviour,
   update the brief in the same commit.
2. **Build** with Kit tokens and the patterns in `Prototypes/Signal/`.
3. **Test** the rules: pure model types in their own file, tested in `Tests/<Name>Tests.swift`.
4. **Push and verify:** `./scripts/ci-status.sh --wait` until green. Never claim done on red CI.
5. **Close out:** tick the brief's done-when boxes you met, set the manifest's `updated` date,
   and write the report (below).

## Code rules

- **SwiftUI first.** UIKit only when SwiftUI can't (see `App/ShakeDetector.swift`).
- **Tokens, not raw values:** `Palette.*`, `Space.*`, `Motion.*`, `Haptic.*`. A one-off value is
  fine inside a prototype if commented; promote it to Kit when a second prototype wants it.
- **Springs, not durations.** Use `Motion.*` or `.spring`/`.snappy`/`.smooth`/`.bouncy`.
  Never `.linear`/`.easeInOut` for UI motion.
- **Every meaningful user action logs an event:** `recorder.record("verb", ["key": "value"])`.
  Name events as short verbs. Describe them in the brief's Data section.
- **Swift 6 concurrency:** views and UI state are `@MainActor` (implicit in SwiftUI). Shared
  constants are computed properties or `Sendable` `static let`s.
- **State:** `@State` for view-local, `@Observable` classes for anything shared within a prototype.
- **No third-party dependencies** without asking (decision D8).
- **Accessibility basics:** labels on custom controls; respect Reduce Motion for big movement.
- Invented content only. No copyrighted assets.

## Definition of done

1. CI is green on your last pushed commit (`./scripts/ci-status.sh` exit 0).
2. New or changed rules have tests.
3. The brief matches what the code does.
4. The report lists what only a phone can confirm.

## Report (end every task with this)

```
## Report
Changed:          <paths>
CI:               green | red — <link>
Not verified:     <what, and why>
Motion & haptics: <element> — <Motion.x / Haptic.y> — <trigger>
Assumptions:      <decisions you made without being told>
Try on phone:     git pull && make, ⌘R, then: <what to do, what to look for>
```

## Phone feedback from the owner

They report one line per finding, e.g. `[signal] glow too strong when pressed`. File each line
under the brief's "Phone notes" (newest first), fix it, and reference it in the report.

## Skills

- `.claude/skills/new-prototype` — idea → brief → scaffold → build → CI green → report.
- `.claude/skills/ship` — push, wait for CI, read failures, fix, repeat.
