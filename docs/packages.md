# Minimal packages for a Serval machine

Ubuntu Server 26.04 base.

```bash
sudo apt update
sudo apt install --no-install-recommends \
  sway \
  waybar \
  foot \
  pipewire \
  wireplumber \
  network-manager \
  wl-clipboard \
  firefox \
  mesa-vulkan-drivers \
  wofi \
  libpipewire-0.3-dev \
  pkg-config
```

Nexus (network TUI):
```bash
cargo install --locked --git https://github.com/CPT-Dawn/Nexus nexus
# or follow their install docs for the user daemon
```

wiremix (audio mixer):
```bash
cargo install --locked --git https://github.com/tsowell/wiremix
```

sriv (photo viewer):
```bash
cargo install --locked --git https://github.com/dllu/sriv
```

notepad (text editor for configs):
```bash
cargo install --locked --git https://github.com/MarketKernel/notepad
```

rodeo (file manager):
```bash
cargo install --locked --git https://github.com/lordgreg/rodeo
```

MagPlay is built and installed from its own repo. A thin wrapper script (or small binary) will be added so it can be launched with a file path like a normal player.

Optional for Magvault proxy encode (until Vulkan video is ready):
```bash
sudo apt install mesa-va-drivers
```

Copy the configs:
```bash
mkdir -p ~/.config/sway ~/.config/waybar
cp config/sway/config ~/.config/sway/
cp config/waybar/config ~/.config/waybar/
cp config/waybar/style.css ~/.config/waybar/
```

Install the manual so F1 and the ? button can find it:
```bash
sudo mkdir -p /usr/share/doc/serval
sudo cp docs/MANUAL.md /usr/share/doc/serval/
```

Start with `sway` from a TTY, or set up a display manager later if wanted.

PipeWire starts from the Sway config. No Pulse compatibility layer.
