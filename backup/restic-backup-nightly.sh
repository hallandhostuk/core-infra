#!/usr/bin/env bash
# Nightly: compose, Caddy, DKIM/config, Terraform files present on the host, backup env is NOT included.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

PATHS=(
  "${COMPOSE_DIR}/docker-compose.yml"
  "${COMPOSE_DIR}/Caddyfile"
  "${COMPOSE_DIR}/mta-sts.txt"
  "${STALWART_VOLUME_MOUNT}"
  /opt/hallandhost-mail/terraform-snapshot
  /etc/hallandhost-mail
)

# Exclude live secrets from the *config* snapshot? We need restore to work.
# restic encrypts the repo; still keep restic.password OFF the backup set.
EXCLUDES=(
  --exclude "/etc/hallandhost-mail/restic.password"
  --exclude "${COMPOSE_DIR}/.env"
)

restic_r2 backup --tag nightly --tag config --host "${BACKUP_TAG_HOST}" "${EXCLUDES[@]}" "${PATHS[@]}"
restic_b2 backup --tag nightly --tag config --host "${BACKUP_TAG_HOST}" "${EXCLUDES[@]}" "${PATHS[@]}"

# Retention
"${SCRIPT_DIR}/restic-prune.sh"
