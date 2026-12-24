# Minimal packages for a Serval machine

Ubuntu Server 26.04 base.

Everything goes through the package manager. Primary is apt. Snap or flatpak only if a tool cannot be packaged for apt. No cargo install on a production machine.

```bash
sudo apt update
sudo apt install --no-install-recommends \
  sway \
  swaylock \
  swayidle \
  waybar \
  librsvg2-common \
  foot \
  wofi \
  fonts-ubuntu \
  fonts-dejavu-core \
  dbus-user-session \
  polkitd \
  pipewire \
  wireplumber \
  pipewire-alsa \
  rtkit \
  network-manager \
  wl-clipboard \
  wtype \
  swayimg \
  firefox \
  thunderbird \
  xdg-desktop-portal-gtk \
  xdg-desktop-portal-wlr \
  mesa-vulkan-drivers \
  rsync \
  ffmpeg \
  openssh-client \
  tmux \
  less
```

Why the less obvious ones are there:

- `librsvg2-common`: without it the icons on Spots and the top bar are blank.
- `fonts-ubuntu`, `fonts-dejavu-core`: Ubuntu Server has no desktop fonts.
- `wtype`: sends the copy and paste keys for Super+c and Super+v.
- `xdg-desktop-portal-*`: file dialogs and screen sharing in Firefox and Thunderbird, which Ubuntu ships as snaps.
- `ffmpeg` includes `ffprobe`.

From the self-hosted apt repo, once it is live (see `docs/apt-repo.md`):
```bash
sudo apt install magvault magplay stix
# + nexus wiremix notepad rodeo bottom essh serval-alttab (after forking, testing, and packaging)
```

Until then the buttons and keys for these tools do nothing.

Third-party tools are forked into the odofad org, the source is tested, then the tested forks are packaged into the self-hosted apt repo.

essh needs tmux on both the local machine and the remote hosts.

MagPlay needs a thin wrapper so it can be launched with a file path like a normal player (to be added).

Optional for Magvault proxy encode (until Vulkan video is ready):
```bash
sudo apt install mesa-va-drivers
```

Copy the configs and icons:
```bash
mkdir -p ~/.config/sway ~/.config/waybar/icons ~/.config/foot ~/.config/swayimg ~/Pictures
cp config/sway/config ~/.config/sway/
cp config/waybar/config ~/.config/waybar/
cp config/waybar/style.css ~/.config/waybar/
cp config/waybar/icons/*.svg ~/.config/waybar/icons/
cp config/foot/foot.ini ~/.config/foot/
cp config/swayimg/config ~/.config/swayimg/
```

Install the manual so Super+F1 and the help button can find it:
```bash
sudo mkdir -p /usr/share/doc/serval
sudo cp docs/MANUAL.md /usr/share/doc/serval/
```

Start with `sway` from a TTY, until the login screen (greetd + tuigreet) is set up.

PipeWire and WirePlumber start as systemd user services when you log in. pipewire-pulse is added only if Firefox or Thunderbird has no sound without it.
