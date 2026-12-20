#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
install -d -m 0755 /opt/hallandhost-mail/backup
install -d -m 0700 /etc/hallandhost-mail
cp -a "${ROOT}/backup/"*.sh /opt/hallandhost-mail/backup/
chmod 0750 /opt/hallandhost-mail/backup/*.sh
install -m 0644 "${ROOT}/backup/systemd/"*.service /etc/systemd/system/
install -m 0644 "${ROOT}/backup/systemd/"*.timer /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now restic-hourly.timer restic-nightly.timer restic-check.timer
echo "Timers enabled. Ensure /etc/hallandhost-mail/backup.env and restic.password exist."
