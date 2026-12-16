#!/usr/bin/env bash
# Reads the team you picked in Xcode's Signing UI and saves it, so `make project` keeps it.
set -euo pipefail
cd "$(dirname "$0")/.."
team=$(grep -Eo 'DEVELOPMENT_TEAM = [A-Z0-9]{10}' Lab.xcodeproj/project.pbxproj 2>/dev/null | head -1 | awk '{print $3}' || true)
if [[ -z "$team" ]]; then
  echo "No team found in Lab.xcodeproj. In Xcode: Lab target → Signing & Capabilities → Team, then re-run."
  exit 1
fi
printf 'DEVELOPMENT_TEAM = %s\n' "$team" > Config/Local.xcconfig
echo "Saved DEVELOPMENT_TEAM = $team to Config/Local.xcconfig"
