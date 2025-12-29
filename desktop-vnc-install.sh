#!/usr/bin/env bash
set -euo pipefail

# ---- Defaults (change if you want) ----
VNC_PASSWORD="${VNC_PASSWORD:-kali}"     # default VNC password
VNC_DISPLAY="${VNC_DISPLAY:-:1}"
VNC_GEOMETRY="${VNC_GEOMETRY:-1366x768}"
VNC_DEPTH="${VNC_DEPTH:-24}"
NOVNC_PORT="${NOVNC_PORT:-6080}"

# Detect user home correctly
USER_NAME="${SUDO_USER:-$USER}"
HOME_DIR="$(getent passwd "$USER_NAME" | cut -d: -f6)"

echo "[*] Installing XFCE + noVNC + VNC server..."
sudo apt update
sudo apt install -y xfce4 xfce4-goodies novnc python3-websockify python3-numpy tightvncserver htop nano neofetch openssl

echo "[*] Creating VNC config..."
mkdir -p "$HOME_DIR/.vnc"

# Write xstartup (your exact content)
tee "$HOME_DIR/.vnc/xstartup" >/dev/null <<'XSTARTUP'
#!/bin/bash
xrdb $HOME/.Xresources
startxfce4 &
XSTARTUP
sudo chmod +x "$HOME_DIR/.vnc/xstartup"

# Set VNC password non-interactively
echo "[*] Setting default VNC password..."
bash -lc "printf '%s\n%s\n\n' '$VNC_PASSWORD' '$VNC_PASSWORD' | vncpasswd -f > '$HOME_DIR/.vnc/passwd'"
sudo chmod 600 "$HOME_DIR/.vnc/passwd"

# Create self-signed cert without prompts
echo "[*] Generating self-signed TLS cert for noVNC..."
openssl req -x509 -nodes -newkey rsa:3072 \
  -keyout "$HOME_DIR/novnc.pem" -out "$HOME_DIR/novnc.pem" \
  -days 3650 -subj "/CN=localhost"

echo
echo "[✓] Install done."
echo "    Default VNC password: $VNC_PASSWORD"
echo "    Next: run ./desktop-vnc-start.sh"
