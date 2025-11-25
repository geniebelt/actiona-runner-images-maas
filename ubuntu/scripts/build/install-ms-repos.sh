#!/bin/bash -e
################################################################################
##  File:  install-ms-repos.sh
##  Desc:  Install official Microsoft package repos for the distribution
################################################################################

# Ensure lsb-release is installed
if ! command -v lsb_release &> /dev/null; then
    apt-get update && apt-get install -y lsb-release
fi

os_label=$(lsb_release -rs)

# Install Microsoft repository
wget https://packages.microsoft.com/config/ubuntu/$os_label/packages-microsoft-prod.deb
dpkg -i packages-microsoft-prod.deb

# update
apt-get install -y apt-transport-https ca-certificates curl software-properties-common
apt-get update
apt-get dist-upgrade -y
