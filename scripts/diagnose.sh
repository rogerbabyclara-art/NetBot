#!/bin/bash
# NetBot - Network Troubleshooting Script
# Usage: ./diagnose.sh [host] [user] [password]

HOST="${VPS_HOST:-43.161.254.31}"
USER="${VPS_USER:-ubuntu}"
PASS="${VPS_PASSWORD}"

echo "=========================================="
echo "  NetBot - Network Diagnostics"
echo "  Target: $USER@$HOST"
echo "  Time: $(date '+%Y-%m-%d %H:%M:%S')"
echo "=========================================="

if [ -z "$PASS" ]; then
  echo "[ERROR] No password provided. Set VPS_PASSWORD secret."
  exit 1
fi

# Use sshpass if available, otherwise expect key-based auth
if command -v sshpass &> /dev/null; then
  AUTH_CMD="sshpass -p '$PASS' ssh -o StrictHostKeyChecking=no -o ConnectTimeout=15"
else
  # Fallback: expect SSH key auth
  AUTH_CMD="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=15"
fi

echo ""
echo "=== System Info ==="
$AUTH_CMD $USER@$HOST "uname -a; uptime" 2>&1

echo ""
echo "=== Disk Usage ==="
$AUTH_CMD $USER@$HOST "df -h | grep -v tmpfs" 2>&1

echo ""
echo "=== Memory ==="
$AUTH_CMD $USER@$HOST "free -h" 2>&1

echo ""
echo "=== Network Interfaces ==="
$AUTH_CMD $USER@$HOST "ip -brief addr show; echo '---'; ip route | head -5" 2>&1

echo ""
echo "=== Listening Ports ==="
$AUTH_CMD $USER@$HOST "ss -tuln | head -25" 2>&1

echo ""
echo "=== Active Connections ==="
$AUTH_CMD $USER@$HOST "ss -tan | head -15" 2>&1

echo ""
echo "=== Top Processes (CPU/Memory) ==="
$AUTH_CMD $USER@$HOST "ps aux --no-headers | sort -rn -k3 | head -10; echo '---'; ps aux --no-headers | sort -rn -k4 | head -10" 2>&1

echo ""
echo "=== Recent Errors (syslog) ==="
$AUTH_CMD $USER@$HOST "journalctl --since '1 hour ago' --priority=err | tail -20" 2>&1

echo ""
echo "=== Running Services ==="
$AUTH_CMD $USER@$HOST "systemctl list-units --type=service --state=running | head -20" 2>&1

echo ""
echo "=========================================="
echo "  Diagnostics Complete"
echo "=========================================="