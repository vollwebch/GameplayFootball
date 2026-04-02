#!/bin/bash
# ============================================================
# Start Xvfb + x11vnc + noVNC
# Provides a virtual display accessible from the browser
# ============================================================

export DISPLAY=:99

# Start virtual display
Xvfb :99 -screen 0 1280x720x24 &
sleep 1

# Start VNC server
x11vnc -display :99 -nopw -forever -shared \
  -rfbport 5900 \
  -bg > /dev/null 2>&1
sleep 1

# Start noVNC (web-based VNC viewer on port 6080)
if [ -f /usr/share/novnc/utils/novnc_proxy ]; then
  /usr/share/novnc/utils/novnc_proxy --vnc localhost:5900 --listen 6080 &
elif command -v websockify &> /dev/null; then
  websockify --web /usr/share/novnc 6080 localhost:5900 &
fi

sleep 1
echo "🖥️  Pantalla virtual lista en http://localhost:6080/vnc.html"
