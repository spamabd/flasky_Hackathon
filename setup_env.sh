#!/bin/bash
echo "=== Phase 1 Hackathon: System Initialization ==="

# System packages update aur tools install karna
sudo apt-get update -y
sudo apt-get install docker.io git -y

# Docker service ko start aur hamesha ke liye enable karna
sudo systemctl enable --now docker

# Current user ko docker group mein add karna
sudo usermod -aG docker $USER

echo "================================================="
echo "System configurations applied successfully!"
echo "IMPORTANT: Please close this terminal and reconnect (or run 'newgrp docker') to apply permissions."
echo "================================================="

