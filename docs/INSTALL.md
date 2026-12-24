# Installing Serval

Serval runs on Ubuntu Server 26.04. Everything comes from the package manager.

## 1. Install the packages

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

What some of them are for:

- `librsvg2-common`: without it the icons on Spots and the top bar are blank.
- `fonts-ubuntu`, `fonts-dejavu-core`: Ubuntu Server has no desktop fonts.
- `wtype`: sends the copy and paste keys for Super+c and Super+v.
- `xdg-desktop-portal-*`: file dialogs and screen sharing in Firefox and Thunderbird, which Ubuntu ships as snaps.
- `ffmpeg` includes `ffprobe`.

## 2. Copy the configs and icons

From a copy of this repo:

```bash
mkdir -p ~/.config/sway ~/.config/waybar/icons ~/.config/foot ~/.config/swayimg ~/Pictures
cp config/sway/config ~/.config/sway/
cp config/waybar/config ~/.config/waybar/
cp config/waybar/style.css ~/.config/waybar/
cp config/waybar/icons/*.svg ~/.config/waybar/icons/
cp config/foot/foot.ini ~/.config/foot/
cp config/swayimg/config ~/.config/swayimg/
```

These replace any configs you already have for the same programs.

## 3. Install the manual

Super+F1 and the help button open it.

```bash
sudo mkdir -p /usr/share/doc/serval
sudo cp docs/MANUAL.md /usr/share/doc/serval/
```

## 4. Start Serval

Log in on a text console and run:

```bash
sway
```

PipeWire and WirePlumber start by themselves when you log in.

## Not packaged yet

Magvault, MagPlay, Vitalstatistix, Settings, Nexus, wiremix, rodeo, notepad, bottom and essh are not installed by the steps above. Their buttons and shortcuts do nothing until the programs are there.

essh also needs tmux on the machines you connect to.
