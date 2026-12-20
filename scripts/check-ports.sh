#!/usr/bin/env bash
# Check mail ports from *this* host. Outbound 25 must be tested from the VPS.
# Usage:
#   MAIL_HOST=mail.hallandhost.co.uk ./scripts/check-ports.sh
# On the VPS, also: nc -vz smtp.gmail.com 25
set -euo pipefail

MAIL_HOST="${MAIL_HOST:-mail.hallandhost.co.uk}"

check() {
  local host="$1" port="$2" label="$3"
  if command -v nc >/dev/null 2>&1; then
    if nc -z -w 5 "${host}" "${port}"; then
      echo "OK  ${label} ${host}:${port}"
    else
      echo "FAIL ${label} ${host}:${port}"
      return 1
    fi
  else
    timeout 5 bash -c "echo >/dev/tcp/${host}/${port}" && echo "OK  ${label} ${host}:${port}"
  fi
}

fail=0
check "${MAIL_HOST}" 25  "SMTP inbound" || fail=1
check "${MAIL_HOST}" 587 "Submission" || fail=1
check "${MAIL_HOST}" 465 "Submissions" || fail=1
check "${MAIL_HOST}" 993 "IMAPS" || fail=1
check "${MAIL_HOST}" 443 "HTTPS" || fail=1

echo
echo "Outbound TCP/25 from the VPS (must succeed before go-live):"
echo "  nc -vz -w 8 gmail-smtp-in.l.google.com 25"
echo "If outbound 25 is blocked, open an OVH ticket. Do not go live on a filtered port 25."

exit "${fail}"
