# Lab

A native iPhone app for trying ideas fast. Each idea is a small **prototype** inside one app.
Agents build them; you run them on your phone and say what to change.

First prototype: **Signal** — a circle on black. Tap: green → yellow → red → green, with a press
glow and a haptic. Every tap is logged with a timestamp.

```mermaid
flowchart LR
    You["You: idea or phone note"] --> Agent["Agent (cloud)<br/>brief → code → push"]
    Agent --> CI["CI (GitHub, macOS)<br/>build + tests"]
    CI -- red --> Agent
    CI -- green --> Mac["Your Mac<br/>git pull && make, ⌘R"]
    Mac --> Phone["iPhone<br/>try it · data logged"]
    Phone --> You
```

## Run it on your phone

First time: follow [docs/phone-setup.md](docs/phone-setup.md) (~15 min). Short version:

```
git clone <this repo> lab && cd lab
make setup        # installs XcodeGen, saves signing, opens Xcode
```
Plug in your iPhone, pick it in Xcode's toolbar, press **⌘R**.

After that, every time: `git pull && make`, then **⌘R**.

On the phone: **shake** for the dev menu (switch prototype, see and share the event log).

## Ask an agent for things

Three shapes keep results consistent:

**New prototype**
> New prototype "Orbit": a dot circles the centre; tap to reverse direction. Key moment: the
> reverse should feel springy, with a haptic. Log every reverse with the angle.

**Change one**
> In Signal, make the glow softer and add a quick double-tap that resets to green.

**Phone feedback** (one line each, where + what)
> [signal] glow looks muddy on yellow
> [signal] haptic on press feels too weak

Every task ends with a report that says what changed, whether CI is green, and exactly what to
try on the phone.

## Where things are

| | |
| --- | --- |
| `Prototypes/` | One folder per prototype. Each has a `BRIEF.md`: intent, feel, rules, data |
| `App/` | The shell: launcher, dev menu, event log |
| `Kit/` | Shared code: logging, design tokens (colours, spacing, motion, haptics) |
| `docs/` | [architecture](docs/architecture.md) · [decisions](docs/decisions.md) · [phone setup](docs/phone-setup.md) |
| `AGENTS.md` | The rules agents follow |

## Commands

```
make setup     one-time Mac setup
make           regenerate the Xcode project and open it
make test      build and test on a simulator (CI runs the same)
make new NAME=Orbit SUMMARY="..."   start a prototype
```

## Your data

Each event is one JSON line in `events.jsonl` on the phone (Files app → On My iPhone → Lab, or
shake → Event log → Share). Example:

```json
{"data":{"from":"green","to":"yellow"},"id":"…","name":"tap","prototype":"signal","session":"…","timestamp":"2026-12-16T21:04:05.123Z"}
```
