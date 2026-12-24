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
  nmtui \
  wl-clipboard \
  firefox \
  mc \
  mesa-vulkan-drivers \
  wofi
```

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

Start with `sway` from a TTY, or set up a display manager later if wanted.

PipeWire starts from the Sway config. No Pulse compatibility layer.
