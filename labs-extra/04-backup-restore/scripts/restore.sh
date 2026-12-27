#!/usr/bin/env bash
set -euo pipefail

ARCHIVE="${1:?Usage: restore.sh <archive> <target_dir>}"
TARGET="${2:?Usage: restore.sh <archive> <target_dir>}"
PASSPHRASE="${BACKUP_PASSPHRASE:-labpass}"

mkdir -p "$TARGET"
gpg --decrypt --batch --passphrase "$PASSPHRASE" "$ARCHIVE" | tar xzf - -C "$TARGET"
echo "Restored to: $TARGET"
ls -la "$TARGET"
