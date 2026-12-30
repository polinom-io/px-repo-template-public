#!/usr/bin/env bash
# Test: every repo shell script and git hook sources the bash guard as the first
# command after `set -euo pipefail` (coding-standards.md 3.5.1). Scripts that run
# before the minimum bash exists are listed in EXEMPT.
set -euo pipefail
# shellcheck source=scripts/require-bash.sh
source "$(dirname "${BASH_SOURCE[0]}")/require-bash.sh"

EXEMPT=()

cd "$(dirname "${BASH_SOURCE[0]}")/.."
# New files count before `git add`; ignored ones don't.
scripts="$(git ls-files --cached --others --exclude-standard -- '*.sh' .githooks)"
prefix='source "$(dirname "${BASH_SOURCE[0]}")/'
failed=0
while IFS= read -r script; do
  [[ -f "$script" && "$script" != scripts/require-bash.sh ]] || continue
  [[ " ${EXEMPT[*]} " == *" $script "* ]] && continue
  # The first line after `set` that is neither blank nor a comment.
  next="$(awk 'seen && !/^[[:space:]]*(#|$)/ { print; exit } /^set -euo pipefail$/ { seen = 1 }' "$script")"
  path="${next#"$prefix"}"
  path="${path%\"}"
  # The line must be exactly the expected one, and its path must lead to the guard.
  if [[ "$next" != "$prefix$path\"" || ! "$(dirname "$script")/$path" -ef scripts/require-bash.sh ]]; then
    echo "error: $script must source scripts/require-bash.sh, relative to its own folder, right after 'set -euo pipefail'" >&2
    failed=1
  fi
done <<<"$scripts"
exit "$failed"
