<p align="center">
  <img src="./serverhardening.jpg" alt="Linux Server Hardening Baseline" width="100%" />
</p>

# Linux Server Hardening Baseline

A minimal, production-ready Linux server hardening baseline (Ubuntu/Debian) applying 5 essential security controls out of the box.

## Included Controls
- `SSH Key-Only` — Disables root login, password authentication, and X11 forwarding via `/etc/ssh/sshd_config.d/99-hardening.conf`.
- `UFW Default-Deny` — Blocks all incoming traffic except explicitly allowed ports (`22/tcp`).
- `Fail2ban (sshd jail)` — Automatically bans IPs after repeated failed SSH login attempts.
- `Kernel sysctl Hardening` — Enables SYN cookies, reverse path filtering, and blocks ICMP redirects.
- `unattended-upgrades` — Automatically installs critical OS and security patches.

## Prerequisites
Before running the script, verify that:
1. You have a non-root user with `sudo` privileges.
2. Your SSH public key is added to `~/.ssh/authorized_keys` and tested in a separate terminal session.

## Usage
```bash
chmod +x hardening-baseline.sh
sudo ./hardening-baseline.sh
```
