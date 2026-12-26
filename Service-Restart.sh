#!/usr/bin/env bash
# Restart a systemd service and verify its state.
set -Eeuo pipefail
if [[ $# -ne 1 ]]; then echo "Usage: sudo $0 <service-name>" >&2; exit 2; fi
service=$1
command -v systemctl >/dev/null || { echo "systemctl is not available on this system." >&2; exit 1; }
if ! systemctl cat "$service" >/dev/null 2>&1; then echo "Unknown systemd service: $service" >&2; exit 1; fi
if (( EUID == 0 )); then systemctl restart "$service"; else command -v sudo >/dev/null || { echo "sudo is required." >&2; exit 1; }; sudo systemctl restart "$service"; fi
if systemctl is-active --quiet "$service"; then echo "✅ Service '$service' restarted and is active."; else echo "❌ Service '$service' is not active after restart." >&2; systemctl status "$service" --no-pager || true; exit 1; fi
