#!/usr/bin/env bash
# First-boot hardening for Ubuntu LTS mail VPS.
# Run as root on the new server. Does not install application secrets.
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "run as root" >&2
  exit 1
fi

ADMIN_SSH_CIDR="${ADMIN_SSH_CIDR:-}"
if [[ -z "${ADMIN_SSH_CIDR}" ]]; then
  echo "Set ADMIN_SSH_CIDR (e.g. 203.0.113.10/32) before running." >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get -y upgrade
apt-get -y install \
  ca-certificates curl gnupg ufw fail2ban unattended-upgrades \
  jq restic git

# Docker Engine (official convenience is avoided; use distro or Docker apt repo)
# TODO: follow current Docker install docs for Ubuntu LTS if the distro packages lag.
if ! command -v docker >/dev/null 2>&1; then
  install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  chmod a+r /etc/apt/keyrings/docker.asc
  . /etc/os-release
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME} stable" \
    > /etc/apt/sources.list.d/docker.list
  apt-get update
  apt-get -y install docker-ce docker-ce-cli containerd.io docker-compose-plugin
fi

# 2 GiB swap — required on 4 GB mail hosts
if ! swapon --show | grep -q '/swapfile'; then
  fallocate -l 2G /swapfile
  chmod 600 /swapfile
  mkswap /swapfile
  swapon /swapfile
  grep -q '/swapfile' /etc/fstab || echo '/swapfile none swap sw 0 0' >> /etc/fstab
fi

# Unattended security upgrades
dpkg-reconfigure -f noninteractive unattended-upgrades

# UFW — default deny. Mail ports as specified.
ufw default deny incoming
ufw default allow outgoing
ufw allow from "${ADMIN_SSH_CIDR}" to any port 22 proto tcp comment 'SSH restricted'
ufw allow 25/tcp comment 'SMTP inbound'
ufw allow 80/tcp comment 'HTTP ACME'
ufw allow 443/tcp comment 'HTTPS JMAP webmail admin'
ufw allow 465/tcp comment 'Submissions'
ufw allow 587/tcp comment 'Submission'
ufw allow 993/tcp comment 'IMAPS'
ufw --force enable

# fail2ban: sshd + optional mail jails after Stalwart logs exist
systemctl enable --now fail2ban

install -d -m 0755 /opt/hallandhost-mail
install -d -m 0700 /etc/hallandhost-mail

echo "Bootstrap complete."
echo "Also configure the OVH network firewall / Edge firewall to the same allow-list."
echo "See docs/ARCHITECTURE.md."
