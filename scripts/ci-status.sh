#!/usr/bin/env bash
# CI result for the current commit (must be pushed). For agents without Xcode.
#   ./scripts/ci-status.sh          print status now
#   ./scripts/ci-status.sh --wait   wait until CI finishes (max 40 min); on failure print the errors
# Exit code: 0 green, 1 red, 2 still running / not found.
set -euo pipefail
cd "$(dirname "$0")/.."

repo=$(git remote get-url origin | sed -E 's#.*github\.com[:/]##; s#.*/git/##; s#\.git$##')
sha=$(git rev-parse HEAD)
wait=false; [[ "${1:-}" == "--wait" ]] && wait=true
deadline=$(( $(date +%s) + 2400 ))

while :; do
  run=$(gh api "repos/$repo/commits/$sha/check-runs" \
    --jq '[.check_runs[] | select(.name=="test")] | first | "\(.id) \(.status) \(.conclusion) \(.html_url)"' 2>/dev/null || true)
  read -r id status conclusion url <<<"${run:-}" || true
  if [[ -z "${id:-}" || "$id" == "null" ]]; then
    echo "No CI run yet for ${sha:0:7} on $repo (pushed? Actions enabled?)"
  else
    echo "CI ${sha:0:7}: $status ${conclusion/null/} $url"
    if [[ "$status" == "completed" ]]; then
      if [[ "$conclusion" == "success" ]]; then exit 0; fi
      echo "---- errors (from job log) ----"
      gh api "repos/$repo/actions/jobs/$id/logs" 2>/dev/null \
        | sed -E 's/^[0-9T:.-]+Z //' \
        | grep -E "error:|warning: .*Swift 6|FAILED|failed|XCTAssert|Testing failed|\*\* TEST|fatal" \
        | grep -v "^##\[" | head -60 || echo "(could not read logs; open the URL above)"
      exit 1
    fi
  fi
  $wait || exit 2
  (( $(date +%s) > deadline )) && { echo "Gave up waiting."; exit 2; }
  sleep 30
done
