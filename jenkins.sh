#!/bin/bash

echo "Updating system..."
sudo dnf update -y

echo "Installing Java 21..."
sudo dnf install java-21-amazon-corretto -y

echo "Adding Jenkins repository..."
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo

echo "Importing Jenkins key..."
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

echo "Installing Jenkins..."
sudo dnf install jenkins -y

echo "Installing Git..."
sudo dnf install git -y

echo "Installing Maven..."
sudo dnf install maven -y

echo "Reloading systemd..."
sudo systemctl daemon-reload

echo "Enabling Jenkins..."
sudo systemctl enable jenkins

echo "Starting Jenkins..."
sudo systemctl start jenkins

echo "Checking Jenkins status..."
sudo systemctl status jenkins --no-pager

echo "Opening port 8080..."
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload

echo "======================================"
echo "Jenkins Installation Completed"
echo "======================================"

echo "Jenkins URL:"
echo "http://YOUR_PUBLIC_IP:8080"

echo "Initial Admin Password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
