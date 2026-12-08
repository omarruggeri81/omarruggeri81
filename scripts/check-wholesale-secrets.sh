#!/usr/bin/env bash
# Reports whether Wholesale secrets are available without printing values.
set -euo pipefail

user="${ACTIVE_NETWORK_WHOLESALE_USERNAME:-}"
pass="${ACTIVE_NETWORK_WHOLESALE_PASSWORD:-}"

echo "Active Network Wholesale secret channel"
echo "  ACTIVE_NETWORK_WHOLESALE_USERNAME: $([[ -n "$user" ]] && echo ready || echo missing)"
echo "  ACTIVE_NETWORK_WHOLESALE_PASSWORD: $([[ -n "$pass" ]] && echo ready || echo missing)"

if [[ -n "$user" && -n "$pass" ]]; then
  echo "Status: ready for authenticated access to https://whs.activenetwork.it/"
  exit 0
fi

echo "Status: waiting for encrypted secrets (Grok Build / Environment Secrets form)."
echo "Do not paste credentials into chat."
exit 1
