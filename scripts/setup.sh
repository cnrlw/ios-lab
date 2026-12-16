#!/usr/bin/env bash
# One-time Mac setup: checks Xcode, installs XcodeGen, saves your signing team, opens the project.
# Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")/.."

say() { printf "\n\033[1m%s\033[0m\n" "$1"; }

say "1/4 Xcode"
if ! xcode-select -p >/dev/null 2>&1 || ! xcodebuild -version >/dev/null 2>&1; then
  echo "Xcode is not installed or not selected."
  echo "Install it from the App Store: https://apps.apple.com/app/xcode/id497799835"
  echo "Then open it once, accept the license, and re-run: make setup"
  exit 1
fi
xcodebuild -version | head -1

say "2/4 XcodeGen"
if ! command -v xcodegen >/dev/null 2>&1; then
  if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is needed to install XcodeGen. Install it from https://brew.sh then re-run: make setup"
    exit 1
  fi
  brew install xcodegen
fi
xcodegen --version

say "3/4 Signing team (Config/Local.xcconfig)"
if [[ -f Config/Local.xcconfig ]] && grep -Eq '^DEVELOPMENT_TEAM *= *[A-Z0-9]{10}' Config/Local.xcconfig; then
  grep DEVELOPMENT_TEAM Config/Local.xcconfig
else
  team=$(security find-certificate -a -c "Apple Development" -p 2>/dev/null \
    | openssl x509 -noout -subject 2>/dev/null \
    | sed -nE 's/.*OU ?= ?([A-Z0-9]{10}).*/\1/p' | head -1 || true)
  if [[ -n "$team" ]]; then
    printf 'DEVELOPMENT_TEAM = %s\n' "$team" > Config/Local.xcconfig
    echo "Found your Apple Development team: $team (saved)"
  else
    echo "No Apple Development certificate found yet. That's normal on a fresh Mac."
    echo "After the project opens: Lab target → Signing & Capabilities → pick your team,"
    echo "build once, then run: make save-team"
  fi
fi

say "4/4 Generate and open"
xcodegen generate --quiet
open Lab.xcodeproj
echo "Pick your iPhone in the Xcode toolbar and press ⌘R. See docs/phone-setup.md if it complains."
