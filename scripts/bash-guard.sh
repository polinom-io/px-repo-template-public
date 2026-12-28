#!/usr/bin/env bash
# Repo guard: source it right after `set -euo pipefail`. Exits 2 when the running bash is
# older than the major.minor in the root .bash-version (macOS /bin/bash is 3.2).
expected="$(tr -d '[:space:]' < "$(dirname "${BASH_SOURCE[0]}")/../.bash-version")"
if ((BASH_VERSINFO[0] < ${expected%.*} || (BASH_VERSINFO[0] == ${expected%.*} && BASH_VERSINFO[1] < ${expected#*.}))); then
  echo "error: this repo's scripts need bash $expected or newer, found bash ${BASH_VERSINFO[0]}.${BASH_VERSINFO[1]}" >&2
  exit 2
fi
