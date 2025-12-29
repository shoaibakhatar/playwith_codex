#!/usr/bin/env bash
set -euo pipefail

VNC_PASSWORD="${VNC_PASSWORD:-kali}"
VNC_DISPLAY="${VNC_DISPLAY:-:1}"
VNC_GEOMETRY="${VNC_GEOMETRY:-1366x768}"
VNC_DEPTH="${VNC_DEPTH:-24}"
NOVNC_PORT="${NOVNC_PORT:-6080}"

USER_NAME="${SUDO_USER:-$USER}"
HOME_DIR="$(getent passwd "$USER_NAME" | cut -d: -f6)"

echo "[*] Killing old VNC session (if any)..."
vncserver -kill "$VNC_DISPLAY" >/dev/null 2>&1 || true

echo "[*] Starting VNC server on $VNC_DISPLAY (port 5901)..."
vncserver "$VNC_DISPLAY" -geometry "$VNC_GEOMETRY" -depth "$VNC_DEPTH"

echo "[*] Starting noVNC on port $NOVNC_PORT..."
# websockify in daemon mode
websockify -D \
  --web=/usr/share/novnc/ \
  --cert="$HOME_DIR/novnc.pem" \
  "$NOVNC_PORT" localhost:5901

echo
echo "[✓] GUI is running."
echo "    Open Codespaces -> Ports -> $NOVNC_PORT -> Open in Browser"
echo "    VNC password: $VNC_PASSWORD"
