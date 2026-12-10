#!/bin/bash
set -euo pipefail

### WHITESPACE ###

echo >> ~/.profile
echo >> ~/.bashrc

### UPDATES ###

sudo apt -y update
sudo apt -y upgrade

### INSTALL RUST ###

# rust needs a C linker, which rustup doesn't provide
sudo apt -y install build-essential
# unattended with "-s -- -y"
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

### INSTALL UV ###

curl -LsSf https://astral.sh/uv/install.sh | sh
echo 'eval "$(uv generate-shell-completion bash)"' >> ~/.bashrc
echo 'eval "$(uvx --generate-shell-completion bash)"' >> ~/.bashrc

### INSTALL STARSHIP ###

# unattended with "-s -- -y"
curl -sS https://starship.rs/install.sh | sh -s -- -y
mkdir -p ~/.config
starship preset plain-text-symbols -o ~/.config/starship.toml
echo 'eval "$(starship init bash)"' >> ~/.bashrc

### INSTALL DOCKER ###

# add docker's official GPG key
sudo apt -y update
sudo apt -y install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
# add the docker repo as a source
sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt-get update
# install docker packages
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
# add the current user to docker group (for convenience)
sudo usermod -aG docker $USER

### CLEANUP ###

sudo apt -y autoremove
sudo apt -y clean
