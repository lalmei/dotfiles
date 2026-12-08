#!/bin/sh
set -eu
[ "$(uname -s)" = Darwin ] || exit 0
src=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)/joinEventScript.applescript
dir="$HOME/Library/Application Scripts/leits.MeetingBar"
[ -d /Applications/MeetingBar.app ] || [ -d "$HOME/Applications/MeetingBar.app" ] || [ -d "$dir" ] || exit 0
mkdir -p "$dir"
staging=$(mktemp -d "$dir/.bearings-XXXXXX")
trap 'rm -rf "$staging"' EXIT
out="$dir/joinEventScript.scpt"
/usr/bin/osacompile -o "$staging/joinEventScript.scpt" "$src"
# Never replace a hook that isn't ours.
if [ -e "$out" ] || [ -L "$out" ]; then
  if ! /usr/bin/osadecompile "$out" > "$staging/old" 2>/dev/null; then
    printf 'MeetingBar: kept existing Join hook at %s\n' "$out" >&2
    exit 0
  fi
  /usr/bin/osadecompile "$staging/joinEventScript.scpt" > "$staging/new"
  if ! cmp -s "$staging/old" "$staging/new"; then
    printf 'MeetingBar: kept existing Join hook at %s\n' "$out" >&2
  fi
  exit 0
fi
# An exclusive link prevents a concurrent save from being overwritten.
ln "$staging/joinEventScript.scpt" "$out"
