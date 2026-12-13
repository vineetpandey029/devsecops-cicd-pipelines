#!/usr/bin/env bash
set -euo pipefail
COST_FILE="${1:?Pass infracost json}"
THRESHOLD="${2:-500}"
DIFF=$(jq -r '.diffTotalMonthlyCost // "0"' "$COST_FILE")
echo "Monthly Cost Delta: \$$DIFF (Threshold: \$$THRESHOLD)"
if awk "BEGIN {exit !($DIFF > $THRESHOLD)}"; then exit 1; fi
