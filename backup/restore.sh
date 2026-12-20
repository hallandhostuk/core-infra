#!/usr/bin/env bash
# Restore mail + config from R2 (default) onto a prepared VPS.
# Usage: sudo ./restore.sh [r2|b2] [snapshot-id|latest]
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

TARGET="${1:-r2}"
SNAP="${2:-latest}"
RESTORE_ROOT="${RESTORE_ROOT:-/var/tmp/hallandhost-restore}"

mkdir -p "${RESTORE_ROOT}"

if [[ "${TARGET}" == "b2" ]]; then
  restic_b2 restore "${SNAP}" --target "${RESTORE_ROOT}"
else
  restic_r2 restore "${SNAP}" --target "${RESTORE_ROOT}"
fi

echo "Restored snapshot ${SNAP} from ${TARGET} into ${RESTORE_ROOT}"
echo "Follow docs/RUNBOOK.md before swapping volumes into place."
echo "Do not start Stalwart until DKIM keys and compose .env are present."
