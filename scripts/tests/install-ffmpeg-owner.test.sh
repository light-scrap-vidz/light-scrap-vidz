#!/usr/bin/env bash
# Checks that install.sh stops before apt when another package owns ffmpeg's file. dpkg is replaced
# by a stub. Run: bash scripts/tests/install-ffmpeg-owner.test.sh
set -euo pipefail
here="$(cd "$(dirname "$0")/../.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT

die() { printf 'error: %s\n' "$*" >&2; exit 1; }
eval "$(sed -n '/^check_ffmpeg_owner()/,/^}/p' "$here/install.sh")"

touch "$tmp/ffmpeg"
owner=""
dpkg() { [ -n "$owner" ] && printf '%s: %s\n' "$owner" "$2"; }

( check_ffmpeg_owner "$tmp/ffmpeg" ) || { echo "FAIL: a file no package owns was refused"; exit 1; }
( check_ffmpeg_owner "$tmp/absent" ) || { echo "FAIL: a missing ffmpeg was refused"; exit 1; }
for owner in ffmpeg ffmpeg:amd64; do
  ( check_ffmpeg_owner "$tmp/ffmpeg" ) || { echo "FAIL: the $owner package was refused"; exit 1; }
done

owner="light-editor-vidz"
if out="$( (check_ffmpeg_owner "$tmp/ffmpeg") 2>&1 )"; then echo "FAIL: a foreign owner was accepted"; exit 1; fi
case "$out" in
  *"sudo apt-get remove light-editor-vidz"*) ;;
  *) echo "FAIL: the message does not name the package to remove: $out"; exit 1 ;;
esac

echo "install.sh ffmpeg owner check: ok"
