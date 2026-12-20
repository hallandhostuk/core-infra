#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

# Hourly mail: keep 48 hourly, 14 daily
# Nightly config: keep 30 daily, 8 weekly, 12 monthly
forget_args=(
  forget --prune
  --keep-hourly 48
  --keep-daily 14
  --keep-weekly 8
  --keep-monthly 12
  --host "${BACKUP_TAG_HOST}"
)

restic_r2 "${forget_args[@]}"
restic_b2 "${forget_args[@]}"
