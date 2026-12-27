#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-/etc/hostname}"
DEST_DIR="${2:-$(dirname "$0")/../backups}"
PASSPHRASE="${BACKUP_PASSPHRASE:-labpass}"

mkdir -p "$DEST_DIR"
STAMP=$(date +%Y%m%d-%H%M%S)
ARCHIVE="$DEST_DIR/backup-$STAMP.tar.gz.gpg"

# -C — сменить каталог, чтобы tar сохранял относительный путь
SRC_DIR="$(dirname "$SRC")"
SRC_NAME="$(basename "$SRC")"
tar -C "$SRC_DIR" -czf - "$SRC_NAME" | gpg --symmetric --cipher-algo AES256 --batch --passphrase "$PASSPHRASE" -o "$ARCHIVE"

echo "Backup created: $ARCHIVE"
ls -lh "$ARCHIVE"

ls -1t "$DEST_DIR"/backup-*.tar.gz.gpg 2>/dev/null | tail -n +8 | xargs -r rm -v
