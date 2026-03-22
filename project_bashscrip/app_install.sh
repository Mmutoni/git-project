#!/bin/bash

#### tools used by developers to set their environment: Java, Maven, Python, Go ####

echo "Updating system..."
sudo apt update -y

echo "Installing Java 21..."
sudo apt install java-21-openjdk-devel -y      

echo "Installing Maven..."
sudo apt install maven -y

echo "Installing Python..."
sudo apt install python3 python3-pip -y

echo "Installing Go..."
GO_VERSION="1.21.0"
GO_TAR="go${GO_VERSION}.linux-amd64.tar.gz"    
GO_INSTALL_DIR="/usr/local/go"

sudo rm -rf "$GO_INSTALL_DIR"
wget https://dl.google.com/go/$GO_TAR
sudo tar -C /usr/local -xzf $GO_TAR
rm -f $GO_TAR

# Create a system-wide profile script for Go    
sudo bash -c 'echo "export PATH=$PATH:/usr/local/go/bin" > /etc/profile.d/go.sh'
sudo chmod +x /etc/profile.d/go.sh
source /etc/profile.d/go.sh

# Apply PATH immediately for current session    
export PATH=$PATH:/usr/local/go/bin

echo "Verifying the InstallationS"

java --version
mvn --version
python3 --version
go version

echo "Installations complete"
