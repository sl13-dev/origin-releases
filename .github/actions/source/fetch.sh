#!/usr/bin/env bash
# Fetches $COMMIT into ./src with $SOURCE_KEY, printing nothing about it.
set -euo pipefail

url=${SOURCE_URL:-git@github.com:sl13-dev/origin.git}
[[ "$COMMIT" =~ ^[0-9a-f]{40}$ ]] || { echo "::error::commit must be a full hash"; exit 1; }
: "${SOURCE_KEY:?the SOURCE_DEPLOY_KEY secret is missing}"

umask 077
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf '%s\n' "$SOURCE_KEY" > "$tmp/key"
cp "$(dirname "$0")/known_hosts" "$tmp/known_hosts"
export GIT_SSH_COMMAND="ssh -i $tmp/key -o IdentitiesOnly=yes -o StrictHostKeyChecking=yes -o UserKnownHostsFile=$tmp/known_hosts"

umask 022
git init -q src
git -C src fetch -q --depth=1 "$url" "$COMMIT"
git -C src checkout -q --detach FETCH_HEAD
[ "$(git -C src rev-parse HEAD)" = "$COMMIT" ]
echo "source ready"
