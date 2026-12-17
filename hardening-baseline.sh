#!/usr/bin/env bash
# Kerlix — Linux Server Hardening Baseline (Ubuntu/Debian)
# Review every setting before running in production and ensure your SSH key is installed first.

set -euo pipefail

# 1. Lock Down SSH (Key-Only & No Root Login)
cat << 'EOF' > /etc/ssh/sshd_config.d/99-hardening.conf
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitEmptyPasswords no
X11Forwarding no
MaxAuthTries 3
EOF
sshd -t && systemctl reload ssh

# 2. Configure Default-Deny Firewall (UFW)
apt-get update -y && apt-get install -y ufw
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp comment 'SSH'
ufw --force enable

# 3. Enable Brute-Force Protection (Fail2ban)
apt-get install -y fail2ban
cat << 'EOF' > /etc/fail2ban/jail.local
[sshd]
enabled = true
port = ssh
maxretry = 5
bantime = 1h
findtime = 10m
EOF
systemctl enable --now fail2ban

# 4. Kernel Network Hardening (sysctl)
cat << 'EOF' > /etc/sysctl.d/99-hardening.conf
net.ipv4.tcp_syncookies = 1
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
net.ipv4.conf.all.accept_redirects = 0
net.ipv6.conf.all.accept_redirects = 0
net.ipv4.conf.all.send_redirects = 0
net.ipv4.icmp_echo_ignore_broadcasts = 1
EOF
sysctl --system

# 5. Enable Automatic Security Updates
apt-get install -y unattended-upgrades
dpkg-reconfigure -f noninteractive unattended-upgrades

echo "Baseline hardening applied successfully."
