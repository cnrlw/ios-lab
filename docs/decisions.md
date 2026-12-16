# Decisions

Short records of choices that shape the repo. Newest last. Add one when you make a choice a
future agent might otherwise undo. Format: what we chose, why, and what would make us revisit.

### D1 · Native SwiftUI, iOS 17+, Swift 6 — 2026-12-16
SwiftUI is Apple's current UI framework and the fastest way to native feel. iOS 17 gives
`sensoryFeedback`, `@Observable`, `containerRelativeFrame` and the modern springs.
Swift 6 language mode catches threading bugs at compile time.
*Revisit if* a prototype needs an iOS 18+/26 API: raise the floor in `project.yml`.

### D2 · XcodeGen generates the Xcode project — 2026-12-16
`.xcodeproj` files are huge, merge badly, and agents edit them poorly. `project.yml` is short and
readable. Cost: run `make` after pulling. [XcodeGen](https://github.com/yonaskolb/XcodeGen)
*Revisit if* XcodeGen stops keeping up with Xcode.

### D3 · One app, many prototypes — 2026-12-16
One install, one signing setup, one place to compare ideas. Prototypes live in folders,
are listed in `App/Registry.swift`, and are picked with `Registry.launchID` or the shake menu.
*Revisit when* a prototype needs its own app identity (icon, permissions, App Store): graduate it.

### D4 · Kit as a local Swift package, split Core / Design — 2026-12-16
The package boundary enforces "shared code never depends on a prototype". `LabCore` is
Foundation-only so its logic is testable anywhere, including Linux.

### D5 · Events as local JSON Lines — 2026-12-16
Append-only, crash-safe, human-readable, opens in any tool. No backend until we need one.
*Revisit when* we want data from more than one phone or live dashboards.

### D6 · CI on a macOS runner is the cloud agent's compiler — 2026-12-16
Cloud agents run on Linux with no Xcode. Every push runs `scripts/test.sh` on GitHub Actions
macOS, and agents read the result with `scripts/ci-status.sh`. Locally, `make test` runs the same.

### D7 · Briefs, not specs — 2026-12-16
Code already says *how*; agents read it well. What code can't hold is *why* and *how it should
feel*. So each prototype has a short `BRIEF.md` (intent, feel, rules, data, done-when, phone notes),
written before the code for new prototypes and updated when we learn something on the phone.
No other per-feature docs.

### D8 · No third-party dependencies by default — 2026-12-16
Apple frameworks cover UI, games (SpriteKit, RealityKit), audio, motion and storage. Each
dependency is a thing to update and a thing agents must learn. Ask before adding one, and record
it here.
