#!/usr/bin/env bash
set -u

echo "=== CloudPress Server Health Check ==="
echo

echo "--- Host ---"
hostnamectl 2>/dev/null || hostname
echo

echo "--- Uptime ---"
uptime
echo

echo "--- Memory ---"
free -h
echo

echo "--- Swap ---"
swapon --show
echo

echo "--- Disk ---"
df -h /
echo

echo "--- Apache ---"
systemctl is-active apache2 || true
echo

echo "--- MySQL ---"
systemctl is-active mysql || true
echo

echo "--- Listening Ports ---"
ss -tulpn
echo

echo "--- Local HTTP ---"
curl -I --max-time 5 http://localhost 2>/dev/null | head -n 1 || true
