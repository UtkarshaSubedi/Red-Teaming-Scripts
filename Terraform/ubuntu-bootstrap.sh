#!/bin/bash

set -e

echo "[+] Updating system and installing Nginx..."
apt-get update -y
apt-get install -y nginx

echo "[+] Creating a basic landing page..."
echo "<h1>Nirvix Secure Portal</h1><p>This is a placeholder page used during red team operations.</p>" > /var/www/html/index.html

echo "[+] Enabling and starting Nginx web server..."
systemctl enable nginx
systemctl restart nginx

echo "[+] Redirector setup is complete. You can access it on port 80."

