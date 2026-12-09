#!/bin/sh

# Docker Compose standalone binary (latest release, v5.8.1) for the old `docker-compose` command.
# install-docker-engine-on-ubuntu20.sh already installs the `docker compose` plugin.
sudo apt-get update
sudo apt-get install ca-certificates curl -y

sudo curl -fSL "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
sudo ln -sf /usr/local/bin/docker-compose /usr/bin/docker-compose

docker-compose version # Docker Compose version v5.8.1
