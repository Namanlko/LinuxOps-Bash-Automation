#!/usr/bin/env bash
# Check whether a TCP port is listening locally.
set -Eeuo pipefail
if [[ $# -ne 1 || ! "$1" =~ ^[0-9]+$ ]] || (( $1 < 1 || $1 > 65535 )); then echo "Usage: $0 <port 1-65535>" >&2; exit 2; fi
port=$1
if command -v ss >/dev/null; then
  result=$(ss -ltnH "sport = :$port" 2>/dev/null || true)
  if [[ -n "$result" ]]; then echo "✅ TCP port $port is LISTENING"; printf '%s\n' "$result"; else echo "❌ TCP port $port is NOT listening"; exit 1; fi
else echo "The 'ss' command is required (usually provided by iproute2)." >&2; exit 1; fi
