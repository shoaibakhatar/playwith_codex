cat > desktop-vnc-start.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

VNC_PASSWORD="${VNC_PASSWORD:-kali}"
VNC_DISPLAY="${VNC_DISPLAY:-:1}"
VNC_GEOMETRY="${VNC_GEOMETRY:-1366x768}"
VNC_DEPTH="${VNC_DEPTH:-24}"
NOVNC_PORT="${NOVNC_PORT:-6080}"

# USE_CERT=1 ./desktop-vnc-start.sh  (only if you really want it)
USE_CERT="${USE_CERT:-0}"

mkdir -p "$HOME/.vnc"

echo "[*] Ensuring VNC password is set..."
printf '%s\n' "$VNC_PASSWORD" | vncpasswd -f > "$HOME/.vnc/passwd"
chmod 600 "$HOME/.vnc/passwd"

echo "[*] Killing old VNC/noVNC (if any)..."
vncserver -kill "$VNC_DISPLAY" >/dev/null 2>&1 || true
pkill -f websockify >/dev/null 2>&1 || true

echo "[*] Starting VNC on $VNC_DISPLAY (5901)..."
vncserver "$VNC_DISPLAY" -geometry "$VNC_GEOMETRY" -depth "$VNC_DEPTH"

echo "[*] Starting noVNC on port $NOVNC_PORT..."
if [ "$USE_CERT" = "1" ] && [ -f "$HOME/novnc.pem" ]; then
  websockify -D --web=/usr/share/novnc --cert="$HOME/novnc.pem" "$NOVNC_PORT" localhost:5901
else
  # Recommended for Codespaces (Codespaces already serves HTTPS externally)
  websockify -D --web=/usr/share/novnc "$NOVNC_PORT" localhost:5901
fi

echo
echo "[✓] GUI is running."
echo "    Open: Codespaces -> Ports -> $NOVNC_PORT -> Open in Browser"
echo "    VNC password: $VNC_PASSWORD"
echo "    Tip: If you changed password and it still fails, hard refresh the noVNC tab (Ctrl+Shift+R)."
EOF

chmod +x desktop-vnc-start.sh
