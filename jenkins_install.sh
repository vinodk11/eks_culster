#!/bin/bash
# AWS EC2 User Data script for Ubuntu auto-update & upgrade

# Log everything to a file
exec > /var/log/user-data.log 2>&1

# Prevent interactive prompts during package installation
export DEBIAN_FRONTEND=noninteractive

# Update package list
apt-get update -y

# Upgrade installed packages
apt-get upgrade -y

# Optional: Full distribution upgrade
apt-get dist-upgrade -y

# Optional: Remove unused packages
apt-get autoremove -y

# Example: Install basic tools
apt-get install -y curl wget unzip git

# Reboot after upgrade (optional)
# reboot

##################installing jdk####################
apt install openjdk-21-jdk -y

##############installing   jenkins ##########################

wget -O /usr/share/keyrings/jenkins-keyring.asc \
https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key

echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]" \
https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
/etc/apt/sources.list.d/jenkins.list > /dev/null

apt update 
apt install jenkins -y
systemctl start jenkins

################### installing terraform ###################

sudo apt install -y curl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

sudo chmod +x kubectl

sudo mv kubectl /usr/local/bin/

kubectl version --client  > /tmp/kubeversion.txt

####################### Kubectl ###################################

########################### eks ctl ####################################
# for ARM systems, set ARCH to: `arm64`, `armv6` or `armv7`
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH

curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"

# (Optional) Verify checksum
curl -sL "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" | grep $PLATFORM | sha256sum --check

tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz

sudo install -m 0755 /tmp/eksctl /usr/local/bin && rm /tmp/eksctl


########################### docker #######################################
# Add Docker's official GPG key:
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

################################ Trivy ##########################
sudo apt-get install -y gnupg
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | sudo tee /usr/share/keyrings/trivy.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main" | sudo tee -a /etc/apt/sources.list.d/trivy.list
sudo apt-get update -y
sudo apt-get install trivy -y 