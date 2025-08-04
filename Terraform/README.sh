#!/bin/bash

echo "Red Team Environment Auto-Deployer"
echo "------------------------------------"
echo

echo "This setup uses Vagrant to spin up a red team lab with two machines:"
echo "- Kali Linux (attacker)"
echo "- Ubuntu Server (redirector or payload host)"
echo

echo "How to run:"
echo "------------"
echo "1. Make sure VirtualBox and Vagrant are installed."
echo "2. Open terminal in this folder."
echo "3. Run: vagrant up"
echo "4. Wait for provisioning to finish."
echo

echo "Files Explained:"
echo "----------------"
echo "Vagrantfile          -> Defines the two VMs, assigns IPs, connects bootstrap scripts"
echo "kali-bootstrap.sh    -> Installs Docker, Covenant, Gophish prereqs, sets up Python HTTP server"
echo "ubuntu-bootstrap.sh  -> Installs Nginx and sets up a fake landing page as redirector"
echo

echo "Result:"
echo "--------"
echo "- Kali is on 10.10.10.5 with Covenant C2 at port 7443 and Python server on 80"
echo "- Ubuntu is on 10.10.10.10 with a fake landing page at port 80"
echo

echo "Teardown (optional):"
echo "---------------------"
echo "Run: vagrant destroy -f"
echo

echo "Done."

