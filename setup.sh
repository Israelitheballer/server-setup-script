#!/bin/bash

# ─── Server Provisioning Script ───────────────────────────
# Automates initial setup of a fresh Ubuntu server
# Author: Nwofor Chigozie Israel
# ──────────────────────────────────────────────────────────

LOG_FILE="setup.log"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "Starting server setup..."
log "Running as user: $(whoami)"

# 1. System Update
log "Updating system packages..."
apt update -y && apt upgrade -y
log "System update complete."

# 2. Install Essential Packages
log "Installing essential packages..."
apt install -y curl git wget ufw htop net-tools
log "Packages installed."

# 3. Create Non-Root User
NEW_USER="gozy"
log "Creating user: $NEW_USER"
useradd -m -s /bin/bash "$NEW_USER"
usermod -aG sudo "$NEW_USER"
log "User $NEW_USER created and added to sudo group."

# 4. Add SSH Key for Non-Root User
log "Setting up SSH access for $NEW_USER..."
mkdir -p /home/$NEW_USER/.ssh
echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKX6jv37ff2YReEGJUb1UHdbX0bLGFhA/z2fYJ8ntf3m gozienwofor@gmail.com" >> /home/$NEW_USER/.ssh/authorized_keys
chmod 700 /home/$NEW_USER/.ssh
chmod 600 /home/$NEW_USER/.ssh/authorized_keys
chown -R $NEW_USER:$NEW_USER /home/$NEW_USER/.ssh
log "SSH key added for $NEW_USER."

# 5. Harden SSH
log "Hardening SSH configuration..."
sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config
sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
systemctl restart sshd
log "SSH hardened."

# 6. Firewall Configuration
log "Configuring firewall..."
ufw default deny incoming
ufw default allow outgoing
ufw allow ssh
ufw --force enable
log "Firewall configured."

log "Server setup complete. See $LOG_FILE for full log."