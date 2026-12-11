#!/usr/bin/env bash
# Repo guard: source it right after `set -euo pipefail`. Exits 2 when the running bash
# is not the major.minor pinned in the root .bash-version (macOS /bin/bash is 3.2).
expected="$(tr -d '[:space:]' < "$(dirname "${BASH_SOURCE[0]}")/../.bash-version")"
actual="${BASH_VERSINFO[0]}.${BASH_VERSINFO[1]}"
if [[ "$actual" != "$expected" ]]; then
  echo "error: this repo's scripts need bash $expected, found bash $actual" >&2
  exit 2
fi
