#!/usr/bin/env bash
# Read-only DNS checks. Does not call registrar APIs.
set -euo pipefail

DOMAIN="${1:-hallandhost.co.uk}"
MAIL_HOST="${2:-mail.hallandhost.co.uk}"

need() { command -v "$1" >/dev/null || { echo "need $1"; exit 1; }; }
need dig

echo "== A ${MAIL_HOST} =="
dig +short A "${MAIL_HOST}"

echo "== MX ${DOMAIN} =="
dig +short MX "${DOMAIN}"

echo "== SPF =="
dig +short TXT "${DOMAIN}"

echo "== DMARC =="
dig +short TXT "_dmarc.${DOMAIN}"

echo "== MTA-STS =="
dig +short TXT "_mta-sts.${DOMAIN}"

echo "== TLS-RPT =="
dig +short TXT "_smtp._tls.${DOMAIN}"

echo "== em / news SPF =="
dig +short TXT "em.${DOMAIN}"
dig +short TXT "news.${DOMAIN}"

echo "== PTR (set IP=) =="
if [[ -n "${IP:-}" ]]; then
  dig +short -x "${IP}"
else
  echo "Export IP=<vps-ipv4> to check PTR"
fi
