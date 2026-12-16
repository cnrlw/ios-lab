# Signal

> The brief holds the *why* and the *feel*. The code holds the *how*.
> Update this file whenever the intent changes or phone testing teaches us something.

## Intent

The smallest possible interactive loop, to prove the whole pipeline (agent → CI → phone → data)
works end to end. One thing on screen, one gesture, one state change, one logged event.

## What you see

- Black screen. Nothing else: no status bar, no home indicator.
- One circle in the middle, about 60% of the screen width.

## Behaviour

| Now    | Tap → |
| ------ | ----- |
| green  | yellow |
| yellow | red    |
| red    | green  |

- Starts green on every launch.
- **Finger down (active state):** the circle brightens, grows a soft glow in its own colour, and
  shrinks slightly. A light haptic.
- **Finger up (tap completes):** colour changes to the next state with a calm spring
  (`Motion.change`). A firmer haptic (`Haptic.commit`).
- Dragging off the circle before lifting cancels the tap (standard iOS button behaviour).

## Data

Every completed tap logs one event:

```json
{"name":"tap","prototype":"signal","data":{"from":"green","to":"yellow"},"timestamp":"2026-12-16T21:04:05.123Z","session":"…","id":"…"}
```

A `launch` event with the starting state is logged when the screen appears.

## Done when

- [x] Cycles green → yellow → red → green (unit-tested in `Tests/SignalTests.swift`)
- [x] Logs every tap with from/to and a millisecond timestamp
- [ ] Looked at on a real iPhone: haptics felt, glow looks good on black, no lag on fast taps

## Not doing (yet)

- Remembering the colour between launches.
- Sound.

## Phone notes

<!-- One line per finding, newest first. Format: [where] what you saw → what you want -->
