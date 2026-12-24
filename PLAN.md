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
- Third-party Rust tools (Nexus, wiremix, sriv, notepad, rodeo, bottom, essh): fork them into the odofad org, test the source, then package the tested forks into the odofad/stable PPA.

## Bars

Two waybar instances. Both are always visible. Dark, minimal, no icons for now (single letters). Scale later if needed.

### Spots (left dock)

- Position: left
- Width: 48px
- Role: launchers only. No workspace indicators, no status.
- Order (top to bottom):
  1. M — Magvault
  2. S — Vitalstatistix
  3. F — Files (rodeo)
  4. T — Terminal
  5. W — Firefox
  6. N — Network (Nexus)
  7. A — Audio (wiremix)
  8. I — Photos (sriv)
  9. P — Video (MagPlay)
  10. R — Resources (bottom)
  11. O — SSH (essh)
  12. C — Settings
  13. ? — Help
- Click launches the tool. Tooltip shows the full name.
- Same actions as the Super+ keybinds.

### Top bar

- Position: top
- Height: 32px
- Role: workspace switching + status.
- Left side: workspace tabs (1–5). Click or Super+number to switch. Current workspace is highlighted.
- Right side (right to left): clock, tray, network status, volume.
- Volume click toggles mute (wpctl). Network shows essid or E for ethernet.
- No launchers on the top bar. Launchers stay on Spots.

### Behaviour notes

- Both bars start with `exec waybar` in the Sway config.
- No XWayland, no Pulse shim. Volume module uses the PipeWire path.
- Theming stays minimal until Phase 1. Dark background, light text, clear active workspace.
- Keyboard remains the primary way to launch tools. The dock is the mouse fallback.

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
| Resource monitor | bottom (btm) | Rust TUI system monitor with graphs. MIT. https://github.com/ClementTsang/bottom |
| SSH / remote sessions | essh | Rust TUI SSH workspace with persistent tmux sessions. MIT. https://github.com/matthart1983/essh |
| Settings | Config file list | A small launcher that shows the relevant config files and opens the chosen one in notepad. |
| Proxy encode | VA-API for now | Keep until Vulkan video encode is stable and reliable on the AMD cards. Then migrate and drop VA-API. |
| Network | Nexus | Rust TUI for NetworkManager. Keyboard-first, D-Bus direct, Wayland-friendly. https://github.com/CPT-Dawn/Nexus |
| Clipboard | wl-clipboard | Wayland native. |
| Remote desktop | WireGuard + wayvnc or RustDesk | Decide later. |

## What it launches

- Magvault (TUI)
- MagPlay (via wrapper for direct file open)
- sriv (photo viewer)
- notepad (for configs)
- rodeo (file manager)
- bottom (resource monitor)
- essh (SSH + tmux sessions)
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
- Nexus, wiremix, sriv, notepad, rodeo, bottom, and essh available.
- MagPlay wrapper for direct open.
- Settings launcher that opens configs in notepad.
- Clipboard working.

**Phase 1 – Polish**
- Keybinds for common tasks.
- Basic theming so it doesn’t look raw.

**Phase 2 – Remote and encode path**
- Remote desktop method locked in and tested.
- Document VA-API packages needed for Magvault encode.
- Note the Vulkan video migration point.

**Phase 3 – Packaging**
- Fork the third-party tools, test the source, package the tested forks into odofad/stable.
- Meta-package or install script that pulls Ubuntu packages + the odofad/stable PPA and installs the Serval configs.
- Keep it reversible.

## Decisions

- 2026-12-24: The top-left corner (48x32) belongs to neither bar. Spots starts below it. The top bar starts to its right.
- 2026-12-24: The settings launcher is a small TUI.
- 2026-12-24: Spots and the bar widgets get icons (set in `docs/mockups/icons/`). This replaces "single letters, no icons for now". Tray apps bring their own icons.
- 2026-12-24: Running-tool marker on Spots is suggested only: white left edge on a running tool, lighter fill on the focused one. Not yet confirmed.

## Open decisions

- How closely Spots needs to match Ubuntu’s dock behaviour.
- Remote desktop method.
- Whether the session auto-starts or is started on demand.
- Exact form of the MagPlay wrapper (shell vs small Rust binary).

## Non-goals

- Full desktop environment.
- Running on the headless production servers.
- Supporting X11 or PulseAudio apps long-term.
- Replacing the Macs used by editors and admin.
