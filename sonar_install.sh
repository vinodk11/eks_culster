#!/bin/bash
# ---------------------------------------------------------------------------
# Script Name: install_docker_and_run_sonarqube.sh
# Description: Installs Docker on Ubuntu and runs SonarQube in a container.
# ---------------------------------------------------------------------------

set -e  # Exit immediately if a command exits with a non-zero status

# Update system packages
echo "Updating system packages..."
sudo apt-get update -y

# Install required dependencies
echo "Installing prerequisites..."
sudo apt-get install -y ca-certificates curl

# Create Docker keyring directory
echo "Setting up Docker GPG key..."
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add Docker repository to apt sources
echo "Adding Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
  https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Update package index
echo "Updating apt package index..."
sudo apt-get update -y

# Install Docker components
echo "Installing Docker components..."
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Enable and start Docker service
echo "Starting and enabling Docker service..."
sudo systemctl enable docker
sudo systemctl start docker

# Run SonarQube container
echo "Deploying SonarQube container..."
sudo docker run -d --name sonarqube -p 9000:9000 sonarqube:25.10.0.114319-community

echo "---------------------------------------------------"
echo "SonarQube is now running on: http://localhost:9000"
echo "Default credentials: admin / admin"
echo "---------------------------------------------------"
