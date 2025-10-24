#!/bin/env sh

# This script will make wireguard configuration autostart on a server system.
# Inspired by https://www.ivpn.net/knowledgebase/linux/linux-autostart-wireguard-in-systemd/

systemctl stop wg-quick@wg0
systemctl disable wg-quick@wg0.service
rm -i /etc/systemd/system/wg-quick@wg0*
systemctl daemon-reload
systemctl reset-failed

