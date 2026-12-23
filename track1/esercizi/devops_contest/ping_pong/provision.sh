#!/usr/bin/env bash
# ferma lo script al primo errore
set -euo pipefail

# evita che l'installazione dei pacchetti rimanga in attesa di un input
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q docker.io
systemctl enable --now docker

# permette all'utente vagrant di usare docker senza sudo
usermod -aG docker vagrant

# aggiungo i nomi dei nodi solo se non ci sono già
grep -Fqx "192.168.60.11 ping" /etc/hosts || echo "192.168.60.11 ping" | tee -a /etc/hosts
grep -Fqx "192.168.60.12 pong" /etc/hosts || echo "192.168.60.12 pong" | tee -a /etc/hosts

# scarico l'immagine in anticipo, così il primo avvio del container è più veloce
docker pull ealen/echo-server:0.9.2

echo "Provisioning finito."

