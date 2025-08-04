# Red Team Attacker Setup – Ansible
This playbook sets up a full red team attacker machine on Kali Linux using Ansible. It installs and runs:

- Covenant C2 (via Docker)
- Python HTTP server for payload delivery
- Gophish for phishing emails
- Impacket tools for credential access and NTLM relay

## Files

| File               | Description                                        |
|--------------------|----------------------------------------------------|
| `redteam-setup.yml` | Main Ansible playbook for attacker environment     |
| `README.md`         | This documentation file                            |

## ✅ Requirements

- Kali Linux (or any Debian-based distro)
- Ansible installed (`sudo apt install ansible`)
- Internet access (to clone tools and pull Docker images)


## ▶️ How to Run
From inside the `ansible-attacker/` directory:
ansible-playbook redteam-setup.yml --ask-become-pass

