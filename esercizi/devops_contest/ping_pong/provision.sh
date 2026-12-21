#!/usr/bin/env bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q docker.io
systemctl enable --now docker
usermod -aG docker vagrant
grep -Fqx "192.168.60.11 ping" /etc/hosts || echo "192.168.60.11 ping" | tee -a /etc/hosts
grep -Fqx "192.168.60.12 pong" /etc/hosts || echo "192.168.60.12 pong" | tee -a /etc/hosts
docker pull ealen/echo-server

echo "Provisioning finito."

