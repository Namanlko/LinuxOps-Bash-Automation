#!/usr/bin/env bash
# Count and display common error/warning lines from a text log.
set -Eeuo pipefail
if [[ $# -lt 1 || $# -gt 2 ]]; then echo "Usage: $0 <log-file> [number-of-matches: default 20]" >&2; exit 2; fi
file=$1; limit=${2:-20}
[[ -r "$file" && -f "$file" ]] || { echo "Log file is not readable: $file" >&2; exit 1; }
[[ "$limit" =~ ^[0-9]+$ ]] && (( limit > 0 )) || { echo "Match limit must be a positive integer." >&2; exit 2; }
echo "Analyzing: $file"
printf 'ERROR matches: '; grep -Eic 'error|failed|failure|critical|fatal' "$file" || true
printf 'WARNING matches: '; grep -Eic 'warn|warning' "$file" || true
echo "Recent matching lines (max $limit):"
grep -Ein 'error|failed|failure|critical|fatal|warn|warning' "$file" | tail -n "$limit" || echo "No matching entries found."
