#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT="${PORT:-8000}"
HOST="${HOST:-0.0.0.0}"
LOG_FILE="${TMPDIR:-/tmp}/presentation-server.log"

is_port_open() {
  python3 - "$PORT" <<'PY'
import socket
import sys

port = int(sys.argv[1])
with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
    s.settimeout(0.3)
    rc = s.connect_ex(("127.0.0.1", port))
sys.exit(0 if rc == 0 else 1)
PY
}

if is_port_open; then
  echo "Presentation server is already running on http://localhost:${PORT}"
  exit 0
fi

cd "$ROOT_DIR"

if [[ "${1:-}" == "--daemon" ]]; then
  nohup python3 -m http.server "$PORT" --bind "$HOST" >"$LOG_FILE" 2>&1 &
  sleep 0.4
  if is_port_open; then
    echo "Presentation server started in background on http://localhost:${PORT}"
    echo "Log file: $LOG_FILE"
  else
    echo "Failed to start presentation server. Check $LOG_FILE" >&2
    exit 1
  fi
else
  echo "Serving presentation on http://localhost:${PORT}/L2/L2.html"
  echo "Press Ctrl+C to stop."
  exec python3 -m http.server "$PORT" --bind "$HOST"
fi
