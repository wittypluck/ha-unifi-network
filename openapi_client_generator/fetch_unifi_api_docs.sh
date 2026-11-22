#!/usr/bin/env bash

# Default Configuration (override via CLI args: ./fetch_unifi_api_docs.sh <IP> <PORT>)
GATEWAY_IP="${1:-unifi}"
SSH_PORT="${2:-22}"
SSH_USER="root"
REMOTE_PATH="/usr/lib/unifi/webapps/ROOT/api-docs/integration.json"
LOCAL_DEST="./integration-new.json"

echo "Downloading integration.json from ${GATEWAY_IP}:${SSH_PORT}..."

# -P specifies the port (uppercase P in scp, unlike lowercase -p in ssh)
# -O forces legacy SCP protocol for UniFi OS compatibility
if scp -O -P "${SSH_PORT}" "${SSH_USER}@${GATEWAY_IP}:${REMOTE_PATH}" "${LOCAL_DEST}"; then
    echo "Success! Saved to ${LOCAL_DEST}"
else
    echo "Failed to retrieve file. Check SSH access, IP, and port." >&2
    exit 1
fi
