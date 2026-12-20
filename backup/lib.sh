#!/usr/bin/env bash
# Shared helpers for restic jobs. Sourced, not executed.

set -euo pipefail

BACKUP_ENV="${BACKUP_ENV:-/etc/hallandhost-mail/backup.env}"

if [[ ! -f "${BACKUP_ENV}" ]]; then
  echo "missing ${BACKUP_ENV}" >&2
  exit 1
fi

# shellcheck disable=SC1090
set -a
source "${BACKUP_ENV}"
set +a

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "required command not found: $1" >&2
    exit 1
  }
}

require_cmd restic
require_cmd docker

restic_r2() {
  RESTIC_REPOSITORY="${R2_RESTIC_REPOSITORY}" restic "$@"
}

restic_b2() {
  RESTIC_REPOSITORY="${B2_RESTIC_REPOSITORY}" \
    B2_ACCOUNT_ID="${B2_ACCOUNT_ID}" \
    B2_ACCOUNT_KEY="${B2_ACCOUNT_KEY}" \
    restic "$@"
}

# Consistent snapshot: pause Stalwart briefly so files are not mid-write.
# TODO: if the pinned Stalwart version documents a supported export/snapshot
# command, prefer that over pause. Do not guess a CLI flag.
with_stalwart_pause() {
  local compose_file="${COMPOSE_DIR}/docker-compose.yml"
  docker compose -f "${compose_file}" --env-file "${COMPOSE_DIR}/.env" pause stalwart
  # shellcheck disable=SC2064
  trap 'docker compose -f "'"${compose_file}"'" --env-file "'"${COMPOSE_DIR}"'/.env" unpause stalwart || true' RETURN
  "$@"
}
