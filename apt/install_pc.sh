#!/bin/env bash
set -e

if [[ ! $(sudo echo 0) ]]; then exit; fi

sudo apt update

sudo apt install -y \
  git \
  # helix editor
  helix \
  # vim editor
  vim \
  # wifi QR code sharing/scanner
  wifi-qr \
  && echo "Installed!";


  


