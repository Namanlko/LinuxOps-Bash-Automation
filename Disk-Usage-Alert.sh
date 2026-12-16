#!/usr/bin/env bash
# Report mounted filesystems at or above a configurable usage threshold.
set -Eeuo pipefail
THRESHOLD="${1:-80}"
[[ "$THRESHOLD" =~ ^[0-9]+$ ]] && (( THRESHOLD >= 1 && THRESHOLD <= 100 )) || { echo "Usage: $0 [threshold_percent: 1-100]" >&2; exit 2; }
echo "Disk usage alert (threshold: ${THRESHOLD}%)"
df -P -x tmpfs -x devtmpfs | awk -v limit="$THRESHOLD" 'NR==1 {print; next} {gsub(/%/,"",$5); if ($5+0 >= limit) {print; found=1}} END {if (!found) print "No filesystem is above the threshold."}'
