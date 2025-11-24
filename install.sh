#!/bin/bash

echo ""
echo "Installing The Dark Side of Professor..."
echo "========================================"

# Update system
echo "[+] Updating system packages..."
pkg update -y && pkg upgrade -y

# Install basic requirements
echo "[+] Installing basic requirements..."
pkg install -y python git curl wget nmap whois net-tools

# Install Python libraries
echo "[+] Installing Python libraries..."
pip install requests bs4 mechanize colorama

# Create necessary directories
echo "[+] Setting up directories..."
mkdir -p tools
mkdir -p templates

# Make main script executable
chmod +x professor.sh

echo ""
echo "[+] Installation Complete!"
echo "[+] Run: ./professor.sh"
echo ""
