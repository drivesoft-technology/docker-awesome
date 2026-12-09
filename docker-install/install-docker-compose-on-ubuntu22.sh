#!/bin/sh

# Docker Compose standalone binary (latest release, v5.8.1) for the old `docker-compose` command.
# install-docker-engine-on-ubuntu22.sh already installs the `docker compose` plugin.
sudo apt-get update
sudo apt-get install ca-certificates curl -y

# Download the binary and its published SHA-256, and install it only if they match
cd "$(mktemp -d)"
curl -fSLO "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-$(uname -m)"
curl -fsSLO "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-$(uname -m).sha256"
sha256sum -c "docker-compose-linux-$(uname -m).sha256" || { echo "docker-compose checksum mismatch" >&2; exit 1; }
sudo install -m 0755 "docker-compose-linux-$(uname -m)" /usr/local/bin/docker-compose
cd - >/dev/null
sudo ln -sf /usr/local/bin/docker-compose /usr/bin/docker-compose

docker-compose version # Docker Compose version v5.8.1
