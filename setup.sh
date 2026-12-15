#!/usr/bin/env bash
# Pasang dependency remote desktop (Ubuntu/Debian)
set -e
apt-get update
apt-get install -y \
  tigervnc-standalone-server openbox xterm scrot fonts-dejavu \
  novnc websockify

# Firefox resmi dari Mozilla (bukan snap)
curl -sL -o /tmp/firefox.tar.xz \
  'https://download.mozilla.org/?product=firefox-latest-ssl&os=linux64&lang=en-US'
mkdir -p /opt
tar -xJf /tmp/firefox.tar.xz -C /opt
rm -f /tmp/firefox.tar.xz

echo "Selesai. Jalankan: ./start.sh"
