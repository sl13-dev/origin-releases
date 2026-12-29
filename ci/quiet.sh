#!/usr/bin/env bash
# Runs a command without showing its output: the logs of this repository are
# public. If it fails, the output goes to the run's draft release, which only
# maintainers can open.
#
# Usage: ci/quiet.sh <name> <command> [args…]   (needs GH_TOKEN and DRAFT)
set -uo pipefail

name=$1
shift
log="$RUNNER_TEMP/$name.log"
start=$SECONDS
code=0
# The command gets no token.
env -u GH_TOKEN "$@" > "$log" 2>&1 || code=$?

awk '/^test result:/ { ok += $4; bad += $6; skip += $8 }
     END { if (ok + bad) printf "tests: %d passed, %d failed, %d ignored\n", ok, bad, skip }' "$log"
if [ "$code" -eq 0 ]; then
  echo "$name: ok ($((SECONDS - start)) s)"
  exit 0
fi
file="log-$GITHUB_JOB-${RUNNER_OS:-}-${RUNNER_ARCH:-}-$name.txt"
cp "$log" "$file"
if gh release upload "$DRAFT" --repo "$GITHUB_REPOSITORY" --clobber "$file" > /dev/null 2>&1; then
  echo "::error::$name failed ($code); see $file in the draft $DRAFT"
else
  echo "::error::$name failed ($code) and its log could not be kept"
fi
exit "$code"
