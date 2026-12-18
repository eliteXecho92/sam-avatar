# Sam avatar

Particle hologram AI avatar that talks to a local Ollama model. Tuned for the OnePlus Nord N200 (4 GB RAM).

## Setup (Termux)

```
pkg install git
git clone https://github.com/eliteXecho92/sam-avatar
cd sam-avatar
```

Add your hologram portrait as `sam.jpg` in this folder (for example copy it from Downloads: `cp ~/storage/downloads/sam.jpg .` after running `termux-setup-storage`).

```
bash setup.sh   # once: installs Python and Ollama, pulls qwen2.5:0.5b
bash start.sh   # every time
```

Open Chrome at http://127.0.0.1:8080 and use the menu to Add to Home screen.
Defaults: 120k particles, model qwen2.5:0.5b at http://127.0.0.1:11434. Change them with the gear button.
