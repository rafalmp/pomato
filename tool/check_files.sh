#!/usr/bin/env bash
# Rejects added merge conflict markers and files larger than 1 MB.
# Usage: check_files.sh --cached          (staged changes)
#        check_files.sh <base> <commit>   (changes between two commits)
set -euo pipefail

max_bytes=1048576
status=0

if [[ $1 == --cached ]]; then
  rev=''
else
  rev=$2
fi

if git diff -U0 --no-color --no-ext-diff "$@" |
  grep -E '^\+(<{7}|>{7}|\|{7})( |$)' >&2; then
  echo 'Merge conflict markers found' >&2
  status=1
fi

while IFS= read -r -d '' file; do
  size=$(git cat-file -s "$rev:$file")
  if ((size > max_bytes)); then
    echo "File larger than 1 MB: $file ($size bytes)" >&2
    status=1
  fi
done < <(git diff --name-only --diff-filter=AMR --ignore-submodules -z "$@")

exit $status
