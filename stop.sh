#!/usr/bin/env bash
# Hentikan semua komponen remote desktop (cocokkan nama proses persis)
for name in Xvfb Xtigervnc openbox x11vnc websockify firefox; do
  for pid in $(pgrep -x "$name" 2>/dev/null); do
    kill "$pid" 2>/dev/null
  done
done
echo "remote desktop dihentikan"
