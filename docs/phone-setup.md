# Getting the app on your iPhone

You need: a Mac with Xcode, your iPhone, a USB cable (first time only), and a free Apple ID.

## First time (about 15 minutes)

1. **Xcode.** Install from the [App Store](https://apps.apple.com/app/xcode/id497799835), open it
   once, let it install components (include the iOS platform).
2. **Sign in.** Xcode → Settings → Accounts → **+** → Apple ID. A free account gives you a
   "Personal Team".
3. **Get the code and set up.** In Terminal:
   ```
   git clone https://github.com/<owner>/<repo>.git lab && cd lab
   make setup
   ```
   It installs [XcodeGen](https://github.com/yonaskolb/XcodeGen) (via [Homebrew](https://brew.sh)),
   saves your signing team, and opens the project.
4. **Phone.** Plug it in, unlock it, tap **Trust** on "Trust This Computer?".
5. **Developer Mode.** On the iPhone: Settings → Privacy & Security → Developer Mode → On, restart.
   (Apple guide: [Enabling Developer Mode](https://developer.apple.com/documentation/xcode/enabling-developer-mode-on-a-device).)
6. **Run.** In Xcode's toolbar pick your iPhone as the destination, press **⌘R**.
7. **If signing fails:** Lab target → Signing & Capabilities → Team → pick your Personal Team.
   If it says the bundle id is taken, add `BUNDLE_ID_PREFIX = com.yourname` to
   `Config/Local.xcconfig`. Then run `make save-team` so `make` keeps it.
8. **If the phone says "Untrusted Developer":** Settings → General → VPN & Device Management →
   your Apple ID → Trust.

Apple's full guide: [Running your app on a device](https://developer.apple.com/documentation/xcode/running-your-app-in-simulator-or-on-a-device).

## Every time after

```
git pull && make
```
then **⌘R** in Xcode. After the first USB run you can usually run over Wi-Fi (same network).

## Good to know

- **7-day limit.** With a free Apple ID the app stops opening after 7 days. Press ⌘R again to
  reinstall. A paid account ($99/yr) gives 1 year and TestFlight.
  [Compare memberships](https://developer.apple.com/support/compare-memberships/).
- **Haptics only work on the phone**, never in the Simulator.
- **Dev menu:** shake the phone. Switch prototypes, see the event log, share `events.jsonl`.
  Simulator: Device → Shake.
- **Your data:** Files app → On My iPhone → Lab → `events.jsonl`.
