# Ansible Docker Lab

This repository contains a minimal lab setup to run **Ansible against Docker containers** simulating remote nodes. It uses Docker Compose to spin up Ubuntu containers with SSH access, and a simple Bash script to set up a virtual environment, install Ansible, and run playbooks.

---

## Prerequisites

- Docker & Docker Compose (v2)
- Python 3.13+
- Bash shell

---

## Repository Structure

- Dockerfile # Container definition for SSH nodes
- docker-compose.yml # Compose file defining three SSH nodes
- inventory.ini # Ansible inventory for the Docker nodes
- playbook-wait-ssh.yml # Playbook to wait for SSH readiness
- test.sh # Bash script to setup environment and run playbooks
- README.md # This file

---

## How It Works

1. **Docker containers**:  
   - 3 Ubuntu 22.04 containers (`node1`, `node2`, `node3`) with `openssh-server` installed  
   - User `ansible` with password `ansible`  
   - Healthcheck ensures SSH port 22 is open

2. **Bash setup script (test.sh)**:
    - Creates and activates a Python virtual environment
    - Installs Ansible if needed
    - Spins up Docker containers (if not running)
    - Waits for SSH readiness
    - Runs the playbook and pings all nodes
    - Cleans up SSH host keys for ephemeral containers

## Usage

- `chmod +x test.sh`
- `bash test.sh`
- Expected output:
  - Virtual environment creation / activation messages
  - Docker containers starting
  - Wait for SSH connections
  - Ansible playbook completes successfully
  - ansible docker_nodes -m ping returns all pong
