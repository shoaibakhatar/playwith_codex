cat > desktop-vnc-install.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

# Defaults (override when running: VNC_PASSWORD=... ./desktop-vnc-install.sh)
VNC_PASSWORD="${VNC_PASSWORD:-kali}"
VNC_DISPLAY="${VNC_DISPLAY:-:1}"
VNC_GEOMETRY="${VNC_GEOMETRY:-1366x768}"
VNC_DEPTH="${VNC_DEPTH:-24}"
NOVNC_PORT="${NOVNC_PORT:-6080}"

echo "[*] Installing XFCE + noVNC + VNC..."
sudo apt update
sudo apt install -y \
  xfce4 xfce4-goodies \
  novnc python3-websockify python3-numpy \
  tightvncserver \
  dbus-x11 \
  openssl htop nano neofetch

echo "[*] Creating VNC config..."
mkdir -p "$HOME/.vnc"

# XFCE startup (fixes settings daemon issue)
cat > "$HOME/.vnc/xstartup" <<'XSTARTUP'
#!/bin/bash
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
xrdb $HOME/.Xresources
exec dbus-launch --exit-with-session startxfce4
XSTARTUP
chmod +x "$HOME/.vnc/xstartup"

echo "[*] Setting VNC password (default: $VNC_PASSWORD)..."
printf '%s\n' "$VNC_PASSWORD" | vncpasswd -f > "$HOME/.vnc/passwd"
chmod 600 "$HOME/.vnc/passwd"

# noVNC cert (optional; Codespaces already uses HTTPS proxy, but keep it available)
echo "[*] Generating noVNC cert (novnc.pem)..."
openssl req -x509 -nodes -newkey rsa:3072 \
  -keyout "$HOME/novnc.pem" -out "$HOME/novnc.pem" \
  -days 3650 -subj "/CN=localhost" >/dev/null 2>&1 || true

echo
echo "[✓] Install complete."
echo "    Next: ./desktop-vnc-start.sh"
EOF

chmod +x desktop-vnc-install.sh
