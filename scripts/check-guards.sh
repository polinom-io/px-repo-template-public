#!/usr/bin/env bash
# Test: every bash script sources the repo guard right after `set -euo pipefail`.
# Bootstrap scripts that run before the pinned bash exists are listed in EXEMPT.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/require-bash.sh"

EXEMPT=()

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
failed=0
while IFS= read -r script; do
  rel="${script#"$root"/}"
  [[ "$rel" == "scripts/require-bash.sh" ]] && continue
  if [[ ${#EXEMPT[@]} -gt 0 && " ${EXEMPT[*]} " == *" $rel "* ]]; then continue; fi
  next="$(grep -A1 -m1 '^set -euo pipefail$' "$script" | tail -n 1 || true)"
  if [[ "$next" != 'source "$(dirname "${BASH_SOURCE[0]}")/require-bash.sh"' ]]; then
    echo "error: $rel does not source require-bash.sh right after 'set -euo pipefail'" >&2
    failed=1
  fi
done < <(find "$root/scripts" -name '*.sh' | sort)
exit "$failed"
