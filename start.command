#!/bin/bash
# Starts Albedo on localhost and opens it in the browser.
cd "$(dirname "$0")" || exit 1
port=4230

show() {
  echo "Albedo: $1"
  [ -n "$ALBEDO_NO_OPEN" ] && return
  open -a "Google Chrome" "$1" 2>/dev/null || open -a Safari "$1"
}

while [ $port -lt 4240 ]; do
  url="http://localhost:$port"
  # Already running: just open it.
  if curl -s -m 2 "$url/" | grep -q "<title>Albedo"; then show "$url"; exit 0; fi
  if ! nc -z 127.0.0.1 $port 2>/dev/null; then
    (sleep 1; show "$url") &
    echo "Keep this window open while you use Albedo. Press Control-C to stop."
    exec python3 -m http.server $port --bind 127.0.0.1
  fi
  port=$((port + 1))
done
echo "No free port between 4230 and 4239."
exit 1
