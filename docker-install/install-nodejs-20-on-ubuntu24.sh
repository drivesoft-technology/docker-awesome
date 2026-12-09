#!/bin/sh

# Node.js 20.20.2 (end-of-life since 2026-04-30)
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg

sudo apt-get purge nodejs -y
sudo apt autoremove -y

sudo mkdir -p /etc/apt/keyrings
# Trust the NodeSource key only if its fingerprints match the ones published at github.com/nodesource/distributions
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key -o /tmp/nodesource.asc
KEYS="$(gpg --show-keys --with-colons /tmp/nodesource.asc | awk -F: '$1=="pub"{p=1} $1=="sub"{p=0} $1=="fpr"&&p{print $10}' | sort | tr '\n' ' ')"
[ "$KEYS" = "6F71F525282841EEDAF851B42F59B5F99B1BE0B4 " ] || { echo "NodeSource key fingerprint mismatch: $KEYS" >&2; exit 1; }
sudo gpg --dearmor --yes -o /etc/apt/keyrings/nodesource.gpg /tmp/nodesource.asc
rm /tmp/nodesource.asc

NODE_MAJOR=20
echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_$NODE_MAJOR.x nodistro main" | sudo tee /etc/apt/sources.list.d/nodesource.list
# Prefer NodeSource over Ubuntu's own nodejs package
printf "Package: nodejs\nPin: origin deb.nodesource.com\nPin-Priority: 600\n" | sudo tee /etc/apt/preferences.d/nodesource

sudo apt-get update -y
sudo apt-get install nodejs -y
sudo apt autoremove -y

sudo npm install -g npm@11

node -v # v20.20.2
npm -v # 11.21.3
