#!/usr/bin/env bash
# Hourly: Stalwart mail data (paused for a consistent snapshot).
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

backup_mail() {
  local paths=("${STALWART_VOLUME_MOUNT}")
  restic_r2 backup --tag hourly --tag mail --host "${BACKUP_TAG_HOST}" "${paths[@]}"
  restic_b2 backup --tag hourly --tag mail --host "${BACKUP_TAG_HOST}" "${paths[@]}"
}

with_stalwart_pause backup_mail
