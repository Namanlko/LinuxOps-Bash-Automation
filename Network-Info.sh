#!/usr/bin/env bash
# Display network interfaces, addresses, default route and DNS configuration.
set -Eeuo pipefail
for cmd in ip; do command -v "$cmd" >/dev/null || { echo "$cmd is required (iproute2)." >&2; exit 1; }; done
echo "===== Network Interfaces and IP Addresses ====="
ip -brief address show
echo
echo "===== Default Route ====="
ip route show default || true
echo
echo "===== DNS Configuration ====="
if [[ -r /etc/resolv.conf ]]; then grep -E '^(nameserver|search|domain)' /etc/resolv.conf || echo "No nameserver entries found."; else echo "/etc/resolv.conf is not readable."; fi
