#!/usr/bin/env bash
# Scaffolds a prototype and registers it.
#   ./scripts/new-prototype.sh Breath "A circle that grows and shrinks with your breath."
# Name: PascalCase, letters only. The id is the lowercase name.
# Works on macOS and Linux (agents run it in the cloud).
set -euo pipefail
cd "$(dirname "$0")/.."

name="${1:-}"
summary="${2:-TODO: one sentence on what this prototype explores.}"
if [[ ! "$name" =~ ^[A-Z][A-Za-z]+$ ]]; then
  echo "Usage: $0 PascalCaseName \"One sentence summary\""; exit 1
fi
id=$(printf '%s' "$name" | tr '[:upper:]' '[:lower:]')
dir="Prototypes/$name"
today=$(date +%Y-%m-%d)
if [[ -e "$dir" ]]; then echo "$dir already exists"; exit 1; fi
if grep -q "\"$id\"" Prototypes/*/*Prototype.swift 2>/dev/null; then echo "id '$id' already used"; exit 1; fi

mkdir -p "$dir"
sed -e "s/__NAME__/$name/g" -e "s/__ID__/$id/g" -e "s/__DATE__/$today/g" \
  docs/brief-template.md > "$dir/BRIEF.md"
# Summary may contain any characters, so write it with printf rather than sed.
summary_escaped=$(printf '%s' "$summary" | sed 's/\\/\\\\/g; s/"/\\"/g')

cat > "$dir/${name}Prototype.swift" <<SWIFT
import LabCore
import SwiftUI

/// Registration: the manifest and the root view. Listed in \`App/Registry.swift\`.
enum ${name}Prototype {
    static let entry = PrototypeEntry(
        manifest: PrototypeManifest(
            id: "$id",
            name: "$name",
            summary: "$summary_escaped",
            status: .exploring,
            updated: "$today",
            tags: []
        ),
        makeRoot: { AnyView(${name}View()) }
    )
}
SWIFT

cat > "$dir/${name}View.swift" <<SWIFT
import LabCore
import LabDesign
import SwiftUI

struct ${name}View: View {
    @Environment(\.recorder) private var recorder

    var body: some View {
        ZStack {
            Palette.background.ignoresSafeArea()
            Text("$name").foregroundStyle(Palette.textPrimary)
        }
        .onAppear { recorder.record("launch") }
    }
}

#Preview {
    ${name}View()
}
SWIFT

# Register above the marker line.
awk -v line="        ${name}Prototype.entry," '
  /\/\/ @new-prototype-insert/ { print line }
  { print }
' App/Registry.swift > App/Registry.swift.tmp && mv App/Registry.swift.tmp App/Registry.swift

echo "Created $dir and registered ${name}Prototype in App/Registry.swift"
echo "Next: fill $dir/BRIEF.md, build the view, set Registry.launchID = \"$id\" to open it on launch."
if command -v xcodegen >/dev/null 2>&1; then xcodegen generate --quiet && echo "Regenerated Lab.xcodeproj"; fi
