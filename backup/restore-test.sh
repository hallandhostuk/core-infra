#!/usr/bin/env bash
# Non-destructive restore drill: restore latest R2 snapshot to a temp dir and
# check that expected paths exist. Does not stop production mail.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

DRILL_DIR="/var/tmp/hallandhost-restore-drill-$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "${DRILL_DIR}"

restic_r2 snapshots --latest 1
restic_r2 restore latest --target "${DRILL_DIR}"

fail=0
for needle in stalwart docker-compose.yml Caddyfile; do
  if ! find "${DRILL_DIR}" -iname "*${needle}*" | grep -q .; then
    echo "DRILL FAIL: did not find ${needle} under ${DRILL_DIR}" >&2
    fail=1
  fi
done

if [[ "${fail}" -ne 0 ]]; then
  exit 1
fi

echo "DRILL OK: snapshot extracted to ${DRILL_DIR}"
echo "Inspect, then delete the drill directory. Record the result in the restore-drill log."
