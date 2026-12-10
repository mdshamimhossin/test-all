#!/bin/sh
set -eu

: "${SOCKS_USER:?Missing SOCKS_USER environment variable}"
: "${SOCKS_PASS:?Missing SOCKS_PASS secret}"

envsubst '${SOCKS_USER} ${SOCKS_PASS}' \
  < /etc/xray/config.template.json \
  > /tmp/config.json

stunnel /etc/stunnel/client.conf &
STUNNEL_PID=$!

sleep 2

if ! kill -0 "$STUNNEL_PID" 2>/dev/null; then
    echo "ERROR: Stunnel client failed to start"
    exit 1
fi

echo "Stunnel TLS tunnel started"

exec /usr/local/bin/xray run -c /tmp/config.json
