#!/usr/bin/env bash
set -euo pipefail

BASE="$(cd "$(dirname "$0")" && pwd)"
TESTDATA="$BASE/testdata"
echo "test-$(date +%s)" > "$TESTDATA/sample.txt"

"$BASE/scripts/backup.sh" "$TESTDATA" "$BASE/backups"
ARCHIVE=$(ls -1t "$BASE/backups"/backup-*.tar.gz.gpg | head -1)
RESTORE_DIR=$(mktemp -d)
"$BASE/scripts/restore.sh" "$ARCHIVE" "$RESTORE_DIR"

RESTORED="$RESTORE_DIR/$(basename "$TESTDATA")"
if [ ! -d "$RESTORED" ]; then
  echo "FAIL: restored path not found: $RESTORED"
  rm -rf "$RESTORE_DIR"
  exit 1
fi

if ! diff -r "$TESTDATA" "$RESTORED"; then
  echo "FAIL: restore mismatch"
  rm -rf "$RESTORE_DIR"
  exit 1
fi

echo "PASS: Extra-04 backup/restore verified"
rm -rf "$RESTORE_DIR"
