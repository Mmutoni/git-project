#!/bin/bash

#packages that are installed in each server everythime a new one is provisioned 

echo "packages installed"

sudo apt update -y
sudo apt install -y git wget unzip curl vim nano htop net-tools tree zip python3 tar
sudo apt upgrade -y
