#!/bin/bash
set -e

# Start virtual screen
Xvfb :0 -screen 0 1920x1080x24 &
export DISPLAY=:0

# Start Fluxbox window manager
fluxbox &

# Start VNC server
x11vnc -display :0 -nopw -forever -shared -rfbport 5900 &

# Start noVNC on port 8080
/opt/novnc/utils/novnc_proxy --vnc localhost:5900 --listen 8080 &

sleep 2

# Launch Chrome normally (tabs visible)
google-chrome \
  --no-sandbox \
  --disable-dev-shm-usage \
  --disable-gpu \
  --start-maximized \
  https://google.com &

wait -n
