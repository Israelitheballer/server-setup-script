# Ubuntu Server Provisioning Script

A Bash script that automates the initial setup and hardening of a fresh Ubuntu server.

## What it does

Running this script on a new Ubuntu server will automatically:

- Update and upgrade all system packages
- Install essential tools: `curl`, `git`, `wget`, `ufw`, `htop`, `net-tools`
- Configure UFW firewall — deny all incoming traffic except SSH
- Create a non-root sudo user
- Harden SSH — disable root login and password authentication
- Log every action with timestamps to both the terminal and a local log file

## Why this matters

Every fresh server starts completely bare and unsecured. Manually configuring each one is slow and inconsistent. This script provisions a server to a secure, usable baseline automatically — the same way every time.

## How to run it

> Must be run on an Ubuntu server with root privileges

```bash
git clone https://github.com/Israelitheballer/server-setup-script.git
cd server-setup-script
chmod +x setup.sh
sudo ./setup.sh
```

## What gets logged

Every action is timestamped and saved to `setup.log` in the same directory:

[2026-06-07 18:10:31] Starting server setup...
[2026-06-07 18:10:31] Updating system packages...
[2026-06-07 18:10:31] System update complete.
[2026-06-07 18:10:31] Firewall configured.
[2026-06-07 18:10:31] User gozy created and added to sudo group.
[2026-06-07 18:10:32] SSH hardened.
[2026-06-07 18:10:32] Server setup complete.

## Technologies used

- Bash scripting
- Linux system administration
- UFW firewall configuration
- SSH hardening
- Ubuntu package management (apt)

## Author

Nwofor Chigozie Israel