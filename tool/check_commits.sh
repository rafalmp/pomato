#!/usr/bin/env bash
# Runs the commit checks on every non-merge commit in <base>..<head>.
# Usage: check_commits.sh <base> <head>
set -euo pipefail

dir=$(dirname "$0")
message=$(mktemp)
trap 'rm -f "$message"' EXIT
status=0

commits=$(git rev-list --reverse --no-merges "$1..$2")
for commit in $commits; do
  echo "Checking $(git log -1 --format='%h %s' "$commit")"
  git log -1 --format=%B "$commit" >"$message"
  "$dir/check_commit_msg.sh" --strict "$message" || status=1
  "$dir/check_files.sh" "$commit^" "$commit" || status=1
done

exit $status
