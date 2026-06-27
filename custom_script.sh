#!/bin/bash
apt-get update -y
apt-get install -y ca-certificates curl wget

# Docker EPAM Lab-package install
wget -O /tmp/docker-lab-files.deb https://storage.googleapis.com/docker-lab-epm/docker-lab-files.deb
apt-get install -y /tmp/docker-lab-files.deb
rm -f /tmp/docker-lab-files.deb

# Official Docker install
install -m 0755 -d /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

SUITE=$(. /etc/os-release && echo "$VERSION_CODENAME")

cat <<EOF > /etc/apt/sources.list.d/docker.sources
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $SUITE
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

usermod -aG docker debian

systemctl enable docker
systemctl start docker

