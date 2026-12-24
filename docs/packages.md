# Minimal packages for a Serval machine

Ubuntu Server 26.04 base.

Use Ubuntu packages wherever possible. Suite tools (magvault, magplay, stix) come from the **odofad/stable** PPA.

```bash
sudo add-apt-repository ppa:odofad/stable
sudo apt update
sudo apt install --no-install-recommends \
  sway \
  waybar \
  foot \
  pipewire \
  wireplumber \
  pipewire-alsa \
  network-manager \
  wl-clipboard \
  firefox \
  mesa-vulkan-drivers \
  wofi \
  rsync \
  ffmpeg \
  ffprobe \
  libsqlite3-dev \
  openssh-client \
  sudo \
  pkg-config
```

From the PPA (once packaged):
```bash
sudo apt install magvault magplay stix
```

Third-party Rust tools (cargo install for now):
```bash
cargo install --locked --git https://github.com/CPT-Dawn/Nexus nexus
cargo install --locked --git https://github.com/tsowell/wiremix
cargo install --locked --git https://github.com/dllu/sriv
cargo install --locked --git https://github.com/MarketKernel/notepad
cargo install --locked --git https://github.com/lordgreg/rodeo
```

MagPlay needs a thin wrapper so it can be launched with a file path like a normal player (to be added).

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
