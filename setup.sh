#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg update -y
pkg install -y python curl
pkg install -y ollama || echo "ollama package not found: use llama.cpp or the NetHunter chroot instead"
termux-setup-storage || true
(ollama serve >/dev/null 2>&1 &) ; sleep 6
ollama pull qwen2.5:0.5b
echo "Setup done. Run: bash start.sh"
