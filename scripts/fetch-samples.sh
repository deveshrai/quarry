#!/bin/bash
# Gets the newest samples from their own repository into samples/quarry. package-ide-apk.py runs
# this first, so an APK always has the latest.
#
#   QUARRY_SAMPLES_REF=<tag or commit>   those instead, to build an older Quarry again
#   QUARRY_SAMPLES_URL=<repository>      from somewhere else, when it's cloned for the first time
#
# Work in samples/quarry that isn't pushed yet is never touched: the samples are then used as they
# are. Without a connection, the ones that are there are used.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$ROOT/samples/quarry"
URL="${QUARRY_SAMPLES_URL:-https://github.com/deveshrai/quarry-samples.git}"
REF="${QUARRY_SAMPLES_REF:-}"
g() { git -C "$DIR" "$@"; }
say() { echo "[samples] $*"; }

if [ ! -e "$DIR/.git" ]; then # not "git clone": older checkouts have build folders left in there
  mkdir -p "$DIR"
  git init -q -b main "$DIR"
  g remote add origin "$URL"
fi

if [ -n "$(g status --porcelain)" ] && g rev-parse -q --verify HEAD >/dev/null; then
  [ -z "$REF" ] || { say "there are changes in samples/quarry, so $REF can't be used" >&2; exit 1; }
  say "changed here and not committed: used as they are"
  exit 0
fi

if ! g fetch -q --tags origin '+refs/heads/*:refs/remotes/origin/*'; then
  g rev-parse -q --verify HEAD >/dev/null || { say "can't get them from $URL" >&2; exit 1; }
  [ -n "$REF" ] || { say "no connection: used as they are, $(g log -1 --format='%h of %cs')"; exit 0; }
fi

if [ -n "$REF" ]; then
  g checkout -q --detach "$REF"
elif g rev-parse -q --verify HEAD >/dev/null && [ -n "$(g rev-list -1 HEAD --not --remotes --tags)" ]; then
  say "commits here that aren't pushed: used as they are"
  exit 0
elif g rev-parse -q --verify refs/heads/main >/dev/null; then
  g checkout -q main
  g merge -q --ff-only origin/main
else
  g checkout -q -b main --track origin/main
fi
say "$(g log -1 --format='%h of %cs: %s')"
