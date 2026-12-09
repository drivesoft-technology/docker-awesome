#!/bin/sh

# Docker Engine CE 28.1.1 (last release Docker publishes for Ubuntu 20.04) + docker compose plugin
sudo apt-get update
sudo apt-get install ca-certificates curl gnupg -y

sudo install -m 0755 -d /etc/apt/keyrings
# Trust the Docker key only if its fingerprints match the ones published at docs.docker.com/engine/install/ubuntu
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /tmp/docker.asc
KEYS="$(gpg --show-keys --with-colons /tmp/docker.asc | awk -F: '$1=="pub"{p=1} $1=="sub"{p=0} $1=="fpr"&&p{print $10}' | sort | tr '\n' ' ')"
[ "$KEYS" = "9DC858229FC7DD38854AE2D88D81803C0EBFCD88 " ] || { echo "Docker key fingerprint mismatch: $KEYS" >&2; exit 1; }
sudo gpg --dearmor --yes -o /etc/apt/keyrings/docker.gpg /tmp/docker.asc
rm /tmp/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  "$(. /etc/os-release && echo "$VERSION_CODENAME")" stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

docker --version # Docker version 28.1.1

sudo systemctl enable --now docker
sudo usermod -aG docker $(whoami)

sudo docker info
