#!/bin/bash
set -euo pipefail

# 1. Validate arguments
if [[ $# -lt 2 ]]; then
    echo "Usage: $0 <host> <port>" >&2
    exit 1
fi

HOST="$1"
PORT="$2"
LOCAL_PORT="8080"
EXIT_CODE=0

# 2. DNS Resolution Check
IP=$(dig +short "$HOST" 2>/dev/null | head -n 1 || true)
if [[ -n "$IP" ]]; then
    echo "[OK]   DNS resolved: $HOST -> $IP"
else
    echo "[FAIL] DNS could not resolve $HOST"
    EXIT_CODE=1
fi

# 3. ICMP Reachability Check 
if ping -c 2 -W 2 "$HOST" >/dev/null 2>&1; then
    echo "[OK]   ICMP ping reachable: $HOST"
else
    echo "[WARN] ICMP ping failed or blocked on $HOST (continuing...)"
fi

# 4. Remote Port Check
if nc -zv -w 3 "$HOST" "$PORT" >/dev/null 2>&1; then
    echo "[OK]   Port $PORT is open on $HOST"
else
    echo "[FAIL] Port $PORT is closed or blocked on $HOST"
    EXIT_CODE=1
fi

# 5. Local Listening Port Check
if ss -tuln | grep -E ":${LOCAL_PORT}([[:space:]]|$)" >/dev/null; then
    echo "[OK]   Local service is listening on port $LOCAL_PORT"
else
    echo "[WARN] Nothing is listening locally on port $LOCAL_PORT"
fi

echo "==================================="
exit "$EXIT_CODE"
