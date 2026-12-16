#!/usr/bin/env bash
# Builds the app and runs all tests on an iPhone Simulator. Used by `make test` and CI.
# Needs macOS + Xcode + XcodeGen.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "== Kit tests (swift test)"
swift test --package-path Kit

echo "== Generate project"
xcodegen generate --quiet

echo "== Pick a simulator"
device=$(xcrun simctl list devices available --json | python3 -c '
import json, re, sys
best = None
for runtime, devices in json.load(sys.stdin)["devices"].items():
    m = re.search(r"iOS-(\d+)-(\d+)", runtime)
    if not m:
        continue
    version = (int(m.group(1)), int(m.group(2)))
    for d in devices:
        if d["name"].startswith("iPhone"):
            key = (version, d["name"])
            if best is None or key > best[0]:
                best = (key, d["udid"], d["name"], version)
if best:
    print(best[1]); print(f"{best[2]} (iOS {best[3][0]}.{best[3][1]})", file=sys.stderr)
')
if [[ -z "$device" ]]; then
  echo "No iPhone simulator found. Xcode → Settings → Components → install an iOS runtime."
  exit 1
fi

mkdir -p build
echo "== Build + app tests"
xcodebuild test \
  -project Lab.xcodeproj \
  -scheme Lab \
  -destination "id=$device" \
  -resultBundlePath "build/TestResults-$(date +%s).xcresult" \
  CODE_SIGNING_ALLOWED=NO \
  -quiet
echo "== All green"
