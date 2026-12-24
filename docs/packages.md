# Minimal packages for a Serval machine

Ubuntu Server 26.04 base.

Everything goes through the package manager. Primary is apt. Snap or flatpak only if a tool cannot be packaged for apt. No cargo install on a production machine.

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
  thunderbird \
  mesa-vulkan-drivers \
  wofi \
  rsync \
  ffmpeg \
  ffprobe \
  libsqlite3-dev \
  openssh-client \
  tmux \
  sudo \
  pkg-config
```

From the PPA / self-hosted repo (once packaged):
```bash
sudo apt install magvault magplay stix
# + nexus wiremix sriv notepad rodeo bottom essh alttab (after forking, testing, and packaging)
```

Third-party tools are forked into the odofad org, the source is tested, then the tested forks are packaged into the self-hosted apt repo.

essh needs tmux on both the local machine and the remote hosts.

MagPlay needs a thin wrapper so it can be launched with a file path like a normal player (to be added).

Optional for Magvault proxy encode (until Vulkan video is ready):
```bash
sudo apt install mesa-va-drivers
```

Copy the configs and icons:
```bash
mkdir -p ~/.config/sway ~/.config/waybar/icons
cp config/sway/config ~/.config/sway/
cp config/waybar/config ~/.config/waybar/
cp config/waybar/style.css ~/.config/waybar/
cp docs/mockups/icons/*.svg ~/.config/waybar/icons/
```

Install the manual so F1 and the help button can find it:
```bash
sudo mkdir -p /usr/share/doc/serval
sudo cp docs/MANUAL.md /usr/share/doc/serval/
```

Start with `sway` from a TTY, or set up a display manager later if wanted.

PipeWire starts from the Sway config. No Pulse compatibility layer.
