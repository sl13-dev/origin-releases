#!/usr/bin/env bash
# Keeps a folder of packages in the run's draft release, with the name that
# "Assemble release" expects.
#
# Usage: ci/keep.sh <name> <dir>   (needs GH_TOKEN and DRAFT)
set -euo pipefail

[ -n "$(ls -A "$2")" ] || { echo "::error::$2 is empty"; exit 1; }
file="build-${GITHUB_RUN_ID}_$1.tar"
tar -cf "$file" -C "$2" .
gh release upload "$DRAFT" --repo "$GITHUB_REPOSITORY" --clobber "$file" > /dev/null
echo "kept $file"
