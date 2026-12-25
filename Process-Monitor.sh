#!/usr/bin/env bash
# Find a process by name and optionally show its details.
set -Eeuo pipefail
if [[ $# -ne 1 ]]; then echo "Usage: $0 <process-name-or-pattern>" >&2; exit 2; fi
pattern=$1
printf 'Processes matching: %s\n' "$pattern"
if ! pgrep -af -- "$pattern"; then echo "No matching process found."; exit 1; fi
echo
echo "Resource summary:"
ps -eo pid,ppid,user,stat,%cpu,%mem,etime,comm --sort=-%cpu | awk -v p="$pattern" 'NR==1 || index($0,p)'
