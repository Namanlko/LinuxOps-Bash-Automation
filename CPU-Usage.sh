#!/usr/bin/env bash
# Show a short CPU load snapshot. Requires uptime and nproc.
set -Eeuo pipefail
command -v uptime >/dev/null && command -v nproc >/dev/null || { echo "uptime and nproc are required." >&2; exit 1; }
echo "CPU cores: $(nproc)"
echo "Load average: $(awk '{print $1, $2, $3}' /proc/loadavg)"
echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
echo "Top CPU-consuming processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 11
