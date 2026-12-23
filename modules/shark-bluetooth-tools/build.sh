#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT="${1:-$ROOT/Shark-Bluetooth-Tools-v0.1.0.zip}"
cd "$ROOT"
chmod 0755 system/bin/hcitool system/bin/bluetoothctl system/bin/btmgmt
zip -qr "$OUT" module.prop customize.sh system README.md
unzip -t "$OUT"
echo "Built: $OUT"
