#!/usr/bin/env bash
# Find old files in a directory; defaults to dry-run. Use --delete to remove.
set -Eeuo pipefail
usage(){ echo "Usage: $0 <directory> <age-days> [--delete]"; }
[[ $# -ge 2 && $# -le 3 ]] || { usage >&2; exit 2; }
dir=$1; days=$2; mode=${3:---dry-run}
[[ -d "$dir" ]] || { echo "Directory not found: $dir" >&2; exit 1; }
[[ "$days" =~ ^[0-9]+$ ]] || { echo "Age must be a non-negative integer." >&2; exit 2; }
[[ "$mode" == --delete || "$mode" == --dry-run ]] || { usage >&2; exit 2; }
echo "Files older than $days days under: $dir"
if [[ "$mode" == --delete ]]; then echo "⚠️ DELETE MODE: matching regular files will be removed."; find "$dir" -type f -mtime "+$days" -print -delete
else echo "DRY-RUN: no files will be deleted. Use --delete after reviewing."; find "$dir" -type f -mtime "+$days" -print
fi
