#!/usr/bin/env bash
# Display RAM and swap usage, with optional warning threshold.
set -Eeuo pipefail
THRESHOLD="${1:-80}"
[[ "$THRESHOLD" =~ ^[0-9]+$ ]] && (( THRESHOLD >= 1 && THRESHOLD <= 100 )) || { echo "Usage: $0 [threshold_percent: 1-100]" >&2; exit 2; }
command -v free >/dev/null || { echo "The 'free' command is required (usually provided by procps)." >&2; exit 1; }
free -h
read -r total used _ < <(free -m | awk '/^Mem:/ {print $2, $3, $4}')
if (( total > 0 )); then pct=$(( used * 100 / total )); echo "RAM utilization: ${pct}%"; (( pct < THRESHOLD )) || echo "WARNING: RAM usage is at/above ${THRESHOLD}%"; fi
