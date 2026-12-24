# Serval Plan

Light desktop session for management machines and Magvault dedicated clients.

## Scope

- Runs on Ubuntu Server 26.04.
- Only for management computers and Magvault clients. Headless servers stay headless.
- Editors and admin staff stay on Macs.
- Modern stack only: Sway (Wayland), PipeWire (no Pulse shim), Vulkan, Rust tools. No X11, no legacy acceleration paths unless temporarily required.

## Packaging

- Everything goes through the package manager. No cargo install, no manual builds, no shortcuts on a production machine.
- Primary: **apt** (Ubuntu packages + the odofad/stable PPA).
- Optional fallback only if a tool cannot be packaged for apt: snap or flatpak.
- Use Ubuntu packages wherever possible (sway, waybar, pipewire, wireplumber, network-manager, ffmpeg, rsync, sqlite, mesa-vulkan-drivers, etc.).
- Package the suite tools (magvault, magplay, stix, and any Serval-specific helpers) in the existing **odofad/stable** PPA.
- Third-party Rust tools (Nexus, wiremix, sriv, notepad, rodeo): fork them into the odofad org, test the source, then package the tested forks into the odofad/stable PPA.

## Core components

| Piece | Choice | Notes |
|-------|--------|-------|
| Compositor | Sway | Wayland only. No XWayland unless forced later. |
| Dock / sidebar | Spots (waybar left) | Left dock called Spots. Launchers for tools. |
| Top bar | waybar top | Workspace tabs on the left of the top bar. Clock, volume, network, tray on the right. Same bar, Ubuntu-style. |
| Sound | PipeWire + WirePlumber | Native only. No pipewire-pulse. |
| Audio mixer | wiremix | Rust TUI mixer for PipeWire. Volumes, routing, devices. Apache-2.0/MIT. https://github.com/tsowell/wiremix |
| Video player | MagPlay | Existing Rust frame-accurate player. Needs a thin wrapper so it can open a file directly from the desktop. |
| Photo viewer | sriv | Rust, winit + wgpu, native Wayland, GPU-accelerated, vim-style keys, thumbnail grid. https://github.com/dllu/sriv |
| Text editor | notepad | Simple graphical editor (Rust + egui). Used for config files. https://github.com/MarketKernel/notepad |
| File manager | rodeo | Dual-pane Rust TUI, Apache-2.0, Norton/MC inspired with Vim-style keys. https://github.com/lordgreg/rodeo |
| Settings | Config file list | A small launcher that shows the relevant config files and opens the chosen one in notepad. |
| Proxy encode | VA-API for now | Keep until Vulkan video encode is stable and reliable on the AMD cards. Then migrate and drop VA-API. |
| Network | Nexus | Rust TUI for NetworkManager. Keyboard-first, D-Bus direct, Wayland-friendly. https://github.com/CPT-Dawn/Nexus |
| Clipboard | wl-clipboard | Wayland native. |
| Remote | WireGuard + wayvnc or RustDesk | Decide later. |

## What it launches

- Magvault (TUI)
- MagPlay (via wrapper for direct file open)
- sriv (photo viewer)
- notepad (for configs)
- rodeo (file manager)
- Vitalstatistix
- Terminal
- Firefox (for web UIs)
- Nexus
- wiremix
- Settings (list of config files)

## Phases

**Phase 0 – Skeleton**
- Minimal package list.
- Sway config that starts a usable session.
- Spots (waybar left) + top bar (workspaces, clock, widgets).
- PipeWire working for sound.
- Nexus, wiremix, sriv, notepad, and rodeo available.
- MagPlay wrapper for direct open.
- Settings launcher that opens configs in notepad.
- Clipboard working.

**Phase 1 – Polish**
- Keybinds for common tasks.
- Basic theming so it doesn’t look raw.

**Phase 2 – Remote and encode path**
- Remote access method locked in and tested.
- Document VA-API packages needed for Magvault encode.
- Note the Vulkan video migration point.

**Phase 3 – Packaging**
- Fork the third-party tools, test the source, package the tested forks into odofad/stable.
- Meta-package or install script that pulls Ubuntu packages + the odofad/stable PPA and installs the Serval configs.
- Keep it reversible.

## Open decisions

- How closely Spots needs to match Ubuntu’s dock behaviour.
- Remote method.
- Whether the session auto-starts or is started on demand.
- Exact form of the MagPlay wrapper (shell vs small Rust binary).
- Exact form of the settings launcher (script vs small TUI).

## Non-goals

- Full desktop environment.
- Running on the headless production servers.
- Supporting X11 or PulseAudio apps long-term.
- Replacing the Macs used by editors and admin.
