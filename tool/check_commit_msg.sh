#!/usr/bin/env bash
# Checks a commit message against the convention described in AGENTS.md.
# Usage: check_commit_msg.sh [--strict] <message-file>
# --strict also rejects fixup!/squash! commits, which must not reach main.
set -euo pipefail

strict=false
if [[ ${1:-} == --strict ]]; then
  strict=true
  shift
fi

header=$(grep -v '^#' "$1" | grep -m1 -v '^[[:space:]]*$' || true)

fail() {
  printf 'Invalid commit message: %s\n  %s\n' "$1" "$header" >&2
  exit 1
}

case $header in
  'Merge '* | 'Revert "'*) exit 0 ;;
  'fixup! '* | 'squash! '* | 'amend! '*)
    $strict && fail 'squash this commit before merging'
    exit 0
    ;;
esac

types='feat|fix|docs|style|refactor|perf|test|build|ci|chore'
pattern="^($types)(\([^()]+\))?!?: ([^ ].*)$"

[[ $header =~ $pattern ]] ||
  fail "expected '<type>(<scope>): <description>', type one of ${types//|/, }"
description=${BASH_REMATCH[3]}
((${#description} <= 50)) ||
  fail "description has ${#description} characters, the limit is 50"
[[ $description != *. ]] || fail 'description must not end with a period'
