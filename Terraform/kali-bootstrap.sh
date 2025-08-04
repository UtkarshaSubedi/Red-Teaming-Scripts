#!/bin/bash

set -e

echo "[+] Updating packages and installing required tools..."
apt-get update -y
apt-get install -y docker.io git python3-pip unzip screen

echo "[+] Cloning Covenant repo to /opt/Covenant..."
git clone https://github.com/cobbr/Covenant /opt/Covenant || echo "Covenant already exists. Skipping clone."
cd /opt/Covenant

echo "[+] Building Covenant Docker image..."
docker build -t covenant .

echo "[+] Running Covenant container on port 7443..."
docker run -d -p 7443:7443 --name covenant covenant || echo "Container may already be running."

echo "[+] Setting up payload hosting server..."
mkdir -p /var/www/html
cd /var/www/html
nohup python3 -m http.server 80 &

echo "[+] Kali attacker machine setup is complete."

