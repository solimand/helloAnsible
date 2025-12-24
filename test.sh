#!/usr/bin/env bash

# test env var
VENV=".venv"
COMPOSE_PROJECT_NAME=ansible-lab
SERVICES=(node1 node2 node3)

# Check if venv exists
if [ ! -d "$VENV" ]; then
  echo "Creating virtual environment..."
  python3.13 -m venv "$VENV"
else
  echo "Virtual environment already exists"
fi

# Check if venv is activated
if [ -z "$VIRTUAL_ENV" ]; then
  echo "Activating virtual environment..."
  . "$VENV/bin/activate"
else
  echo "Virtual environment already active: $VIRTUAL_ENV"
fi

# Check if ansible is installed
if ! command -v ansible >/dev/null 2>&1; then
  echo "Installing ansible..."
  pip install --upgrade pip
  pip install ansible
else
  echo "Ansible already installed"
fi

# Check if any containers exist
if docker compose ps -q | grep -q .; then
  echo "Containers already exist"
else
  echo "No containers found, building and starting..."
  docker compose up -d --build
fi

# Wait until all containers are healthy
for svc in "${SERVICES[@]}"; do
    echo "Waiting for $svc to be healthy..."
    until [ "$(docker inspect --format='{{.State.Health.Status}}' $svc 2>/dev/null || echo unhealthy)" = "healthy" ]; do
        sleep 2
    done
done

ssh-keygen -R "[localhost]:2222"
ssh-keygen -R "[localhost]:2223"
ssh-keygen -R "[localhost]:2224"

ansible-playbook playbook-wait-ssh.yml
ansible docker_nodes -m ping

# docker-compose down
deactivate
echo "Virtual environment deactivated"
