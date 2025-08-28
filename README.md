# Ansible Observability Bootstrap

This repo bootstraps fresh Linux hosts with:
- Baseline packages and light sysctl hardening
- Users + SSH keys
- Docker Engine (with sane logs)
- Prometheus Node Exporter (systemd)
- Firewall rules (firewalld on RHEL, optional ufw on Debian)

## Prereqs

- Control machine: Ansible 2.15+ (`pip install ansible`)
- SSH access to target(s) with sudo privileges
- Python on targets (usually present on RHEL/Ubuntu)
- Update `hosts.ini` and `group_vars/all.yml` with your hosts, users, and keys

## Quick Start

```bash
# 1) Clone and cd
git clone https://github.com/<your-user>/ansible-observability-bootstrap.git
cd ansible-observability-bootstrap

# 2) Sanity check connectivity
ansible-playbook playbooks/ping.yml

# 3) Run the full bootstrap (idempotent)
ansible-playbook playbooks/site.yml

# 4) Verify services & port
ansible-playbook playbooks/verify.yml

