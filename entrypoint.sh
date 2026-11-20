#!/bin/sh
set -e

# Resolve proxy URL.
PX=""
if [ -n "$WEBSHARE_TOKEN" ]; then
  PX=$(/usr/bin/resolve-proxy 2>/dev/null || true)
elif [ -n "$PROXY_USERNAME" ] && [ "$PROXY_USERNAME" != "USERNAME" ] && \
     [ -n "$PROXY_PASSWORD" ] && [ "$PROXY_PASSWORD" != "PASSWORD" ]; then
  PX="http://${PROXY_USERNAME}:${PROXY_PASSWORD}@${PROXY_HOST:-isp.decodo.com}:${PROXY_PORT:-10000}"
fi

# Start Lightpanda with the proxy (if configured).
if [ -n "$PX" ]; then
  /usr/bin/lightpanda serve --host 0.0.0.0 --advertise-host "${ADVERTISE_HOST:-127.0.0.1}" --port 9222 --http-proxy "$PX" &
else
  /usr/bin/lightpanda serve --host 0.0.0.0 --advertise-host "${ADVERTISE_HOST:-127.0.0.1}" --port 9222 &
fi
LP_PID=$!

# Wait for CDP.
for i in $(seq 1 30); do
  if wget -qO- "http://127.0.0.1:9222/json/version" >/dev/null 2>&1; then break; fi
  sleep 1
done

# Run the scraper.
/usr/bin/gonewsk
RC=$?
kill $LP_PID 2>/dev/null || true
exit $RC