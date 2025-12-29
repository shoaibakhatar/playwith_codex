Here’s an “awesome” **README.md** you can paste in your repo (tailored to your two scripts + Codespaces + XFCE/noVNC).

````md
# 🐉 Kali / Pentest Desktop in GitHub Codespaces (XFCE + noVNC)

Run a lightweight Linux desktop (XFCE) **inside GitHub Codespaces** and access it in your browser using **noVNC**.  
Includes one-command scripts to **install** and **start** the GUI.

> ✅ Works great for web tools, terminal workflows, and lightweight GUI apps inside Codespaces.

---

## ✨ What you get

- **XFCE Desktop** (fast + light)
- **noVNC** (GUI in browser, via Codespaces Ports)
- **VNC Server** (TightVNC)
- Simple scripts:
  - `desktop-vnc-install.sh` → installs everything + configures VNC
  - `desktop-vnc-start.sh` → starts VNC + noVNC each session

---

## 🚀 Quick Start (2 commands)

From your Codespaces terminal:

```bash
chmod +x desktop-vnc-install.sh desktop-vnc-start.sh
./desktop-vnc-install.sh
./desktop-vnc-start.sh
````

Then open the desktop:

1. Go to **Codespaces → Ports**
2. Find port **6080**
3. Click **Open in Browser**
4. Enter VNC password (default): **kali**

---

## 🔐 Default Settings

| Setting        | Default           |
| -------------- | ----------------- |
| VNC Password   | `kali`            |
| VNC Display    | `:1`              |
| VNC Port       | `5901` (internal) |
| noVNC Web Port | `6080`            |

### Change defaults (optional)

You can override settings per run:

```bash
VNC_PASSWORD="mypassword" NOVNC_PORT=6080 VNC_GEOMETRY="1600x900" ./desktop-vnc-install.sh
VNC_PASSWORD="mypassword" ./desktop-vnc-start.sh
```

---

## 🧩 How it works

* VNC server runs on `localhost:5901`
* noVNC (websockify) proxies it to `:6080`
* Codespaces exposes port **6080** so you can open it in your browser

---

## 🛠 Useful Commands

### Check if services are running

```bash
ss -lntp | grep 6080 || true
ps aux | grep -E "websockify|Xtightvnc|Xvnc|vncserver" | grep -v grep
```

### Restart GUI

```bash
vncserver -kill :1 2>/dev/null || true
pkill -f websockify || true
./desktop-vnc-start.sh
```

### Stop GUI

```bash
vncserver -kill :1 2>/dev/null || true
pkill -f websockify || true
```

---

## 🧯 Fix: XFCE error “Failed to start settings daemon”

If you see `dbus-launch` missing:

```bash
sudo apt update
sudo apt install -y dbus-x11
```

Then restart:

```bash
vncserver -kill :1 2>/dev/null || true
pkill -f websockify || true
./desktop-vnc-start.sh
```

---

## 💾 Storage Tips (Codespaces is usually ~32GB)

Check disk + memory:

```bash
df -h
free -h
docker system df 2>/dev/null || true
```

Clean Docker junk (if you used Docker heavy images):

```bash
docker system prune -a --volumes -f
```

Find biggest folders:

```bash
du -h ~ --max-depth=2 2>/dev/null | sort -hr | head -n 20
```

---

## 🔒 Security Notes

* Keep port **6080** set to **Private** in Codespaces Ports unless you know what you’re doing.
* Default password is `kali` → change it if you expose the port.

---

## ⚙️ Auto-start on Codespace launch (optional)

If you use a devcontainer, add this to `.devcontainer/devcontainer.json`:

```json
{
  "postCreateCommand": "bash desktop-vnc-install.sh",
  "postStartCommand": "bash desktop-vnc-start.sh"
}
```

---

## 📁 Files

* `desktop-vnc-install.sh` — installs XFCE + noVNC + VNC and writes config
* `desktop-vnc-start.sh` — starts VNC server + noVNC proxy

---

## ✅ Credits

Built for GitHub Codespaces + XFCE + noVNC workflow.

```

If you want, paste your current README and I’ll merge this into it (keeping your Kali/Docker parts + adding a clean “GUI Desktop” section).
::contentReference[oaicite:0]{index=0}
```
