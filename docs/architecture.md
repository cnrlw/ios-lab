# Architecture

One native iOS app ("Lab") that holds many prototypes. Each prototype is a folder.
The app shell, the shared Kit, and the prototypes have strict one-way dependencies.

```mermaid
flowchart TB
    subgraph App["App/ — the shell"]
        Root["RootView<br/>shows active prototype"]
        Reg["Registry<br/>list of prototypes + launchID"]
        Dev["Dev menu (shake)<br/>switch · event log · export"]
    end
    subgraph Protos["Prototypes/ — one folder each"]
        S["Signal/<br/>BRIEF.md · SignalPrototype · SignalView · SignalLight"]
        N["Next…/"]
    end
    subgraph Kit["Kit/ — Swift package"]
        Core["LabCore (Foundation only)<br/>LabEvent · EventLog · EventRecorder · PrototypeManifest"]
        Design["LabDesign (SwiftUI)<br/>Palette · Space · Motion · Haptic · PressableStyle"]
    end
    File[("Documents/events.jsonl")]

    Reg --> S & N
    Root --> Reg
    S & N --> Core & Design
    App --> Core & Design
    Core --> File
```

Arrows mean "imports". Nothing points back up: Kit never imports App or Prototypes, and
prototypes never import each other.

## The pieces

| Path | Owns | Rule |
| --- | --- | --- |
| `App/` | Entry point, registry, launcher, dev menu, event log screen, services | No prototype logic here |
| `Prototypes/<Name>/` | `BRIEF.md`, `<Name>Prototype.swift` (manifest + root), views, model | Never import another prototype. Generic things go to Kit |
| `Kit/Sources/LabCore` | Events, logging, manifests | Foundation only. No SwiftUI, no UIKit |
| `Kit/Sources/LabDesign` | Design tokens and reusable styles | Change a token only when every prototype should get it |
| `Tests/` | App-level tests (prototype rules, registry) | Each prototype's model gets a test file |
| `Kit/Tests/` | Kit tests | Run with `swift test --package-path Kit` |
| `project.yml` | The Xcode project (XcodeGen) | Edit this, never the generated `.xcodeproj` |
| `docs/` | Why things are the way they are | Short, current |

## How a prototype runs

1. `Registry.launchID` (or the launcher, or the dev menu) picks a prototype.
2. `RootView` calls its `makeRoot()` and injects an `EventRecorder` stamped with the prototype id
   and this launch's session id.
3. The prototype reads `@Environment(\.recorder)` and calls `recorder.record("name", [...])`.
4. Each event is one line in `Documents/events.jsonl`. See it in the dev menu, share it, or open
   it in the Files app (On My iPhone → Lab).

## Inside a prototype

```
Prototypes/Signal/
├── BRIEF.md              intent, feel, rules, data, done-when, phone notes
├── SignalPrototype.swift manifest + root view (registered in App/Registry.swift)
├── SignalView.swift      SwiftUI: what you see and touch
└── SignalLight.swift     model: pure Swift rules, unit-tested
```

Split model from view when there are rules worth testing. A tiny prototype can be one view file.

## Games and other kinds of app

A prototype's root is any SwiftUI view, so it can be:

- **2D game:** `SpriteView(scene:)` with a SpriteKit `SKScene`.
- **3D / AR:** `RealityView` (RealityKit) or `SceneView` (SceneKit).
- **Custom drawing at 60–120 fps:** `TimelineView(.animation)` + `Canvas`, or Metal shaders via
  `.colorEffect` / `.layerEffect`.
- **Normal app screens:** `NavigationStack`, `TabView`, lists, sheets.

All are Apple frameworks, no dependencies. When a prototype grows into a product, it graduates to
its own repo, taking Kit with it.

## Data

- Format: [JSON Lines](https://jsonlines.org), one `LabEvent` per line:
  `id`, `timestamp` (ISO 8601, ms), `session` (per launch), `prototype`, `name`, `data` (strings).
- Stays on the phone. Nothing is sent anywhere.
- Rule: every meaningful user action logs an event. It costs one line and lets us analyse later.
