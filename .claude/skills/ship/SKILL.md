---
name: ship
description: Push the current branch, wait for the macOS CI build and tests, read failures, fix, and repeat until green. Use before saying any task is done, or when the user says "ship it", "push", or "is CI green?".
---

# ship

1. `git status` — commit everything intended, nothing generated (`*.xcodeproj`, `App/Info.plist`, `build/`).
2. `git push -u origin <branch>`.
3. `./scripts/ci-status.sh --wait` (takes ~5–15 min; run it in the background if you have other work).
4. Red? The script prints compiler errors and failed assertions. Fix the first error first; Swift
   errors cascade. Common ones:
   - *"not concurrency-safe"* → make the static a computed property, or the type `Sendable`.
   - *"cannot find X in scope"* in a test → `@testable import Lab`, or the file isn't under `Tests/`.
   - *"is only available in iOS 18"* → use an iOS 17 API or `if #available`; don't raise the floor silently.
   If the log excerpt isn't enough, open the printed URL or
   `gh api repos/<owner>/<repo>/actions/jobs/<id>/logs`.
5. Commit the fix, push, go to 3. After 5 red rounds on the same error, stop and report what you tried.
6. Green → write the report from `AGENTS.md`.
