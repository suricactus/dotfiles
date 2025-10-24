#!/bin/env sh

# This script will make wireguard configuration autostart on a server system.
# Inspired by https://www.ivpn.net/knowledgebase/linux/linux-autostart-wireguard-in-systemd/

WG_CONFIG="/etc/wireguard/wg0.conf"

if [ ! -f "$WG_CONFIG ]; then
  echo "Error: missing wireguard configuration file at $WG_CONFIG." >&2
  echo "Please ensure WireGuard is installed and configured correctly." >&2
  exit 1
fi

# Add the WireGuard service to systemd:
systemctl enable wg-quick@wg0.service
systemctl daemon-reload

# Start the new service immediately:
systemctl start wg-quick@wg0

# Check the service status:
systemctl status wg-quick@wg0

echo "Setup completed!"

VPN_IP=$()

echo "Try to connect to this server via the VPN IP: "

