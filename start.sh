#!/data/data/com.termux/files/usr/bin/bash
cd "$(dirname "$0")"
termux-wake-lock 2>/dev/null || true
pgrep -x ollama >/dev/null || (OLLAMA_KEEP_ALIVE=30m ollama serve >/dev/null 2>&1 &)
sleep 3
(python -m http.server 8080 --bind 0.0.0.0 >/dev/null 2>&1 &)
IP=$(ip -4 addr show wlan0 2>/dev/null | awk '/inet /{print $2}' | cut -d/ -f1)
echo "Sam is running."
echo "On this phone, open Chrome: http://127.0.0.1:8080"
[ -n "$IP" ] && echo "From another device on Wi-Fi: http://$IP:8080"
