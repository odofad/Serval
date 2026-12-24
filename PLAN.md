# Serval Plan

Light desktop session for management machines and Magvault dedicated clients.

## Scope

- Runs on Ubuntu Server 26.04.
- Only for management computers and Magvault clients. Headless servers stay headless.
- Editors and admin staff stay on Macs.
- Modern stack only: Sway (Wayland), PipeWire (no Pulse shim), Vulkan, Rust tools. No X11, no legacy acceleration paths unless temporarily required.

## Packaging

- Everything goes through the package manager. No cargo install, no manual builds, no shortcuts on a production machine.
- Primary: **apt** (Ubuntu packages + a self-hosted apt repository).
- Optional fallback only if a tool cannot be packaged for apt: snap or flatpak.
- Use Ubuntu packages wherever possible (sway, waybar, pipewire, wireplumber, network-manager, firefox, thunderbird, ffmpeg, rsync, sqlite, mesa-vulkan-drivers, etc.).
- Self-hosted apt repo (reprepro) replaces Launchpad. See `docs/apt-repo.md`.
- Package the suite tools (magvault, magplay, stix, and any Serval-specific helpers) into the self-hosted repo.
- Third-party Rust tools (Nexus, wiremix, sriv, notepad, rodeo, bottom, essh, alttab): fork them into the odofad org, test the source, then package the tested forks into the self-hosted repo.
- `scripts/build-from-github.sh` builds a .deb from a GitHub repo (Rust projects, uses cargo-deb).

## Bars

Two waybar instances. Both are always visible. Dark, minimal. Spots and bar widgets use the icon set in `docs/mockups/icons/` (24px line icons). Scale later if needed.

### Spots (left dock)

- Position: left
- Width: 48px
- Starts below the top-left corner (margin-top: 32px). The 48x32 corner belongs to neither bar.
- Role: launchers only. No workspace indicators, no status.
- Order (top to bottom), icons from `docs/mockups/icons/`:
  1. magvault — Magvault
  2. stix — Vitalstatistix
  3. files — Files (rodeo)
  4. term — Terminal
  5. firefox — Firefox (fox kit)
  6. thunderbird — Thunderbird
  7. network — Network (Nexus)
  8. audio — Audio (wiremix)
  9. photos — Photos (sriv)
  10. video — Video (MagPlay)
  11. resources — Resources (bottom)
  12. ssh — SSH (essh)
  13. settings — Settings
  14. help — Help
- Click launches the tool. Tooltip shows the full name.
- Same actions as the Super+ keybinds.
- Icons are installed to `~/.config/waybar/icons/` and referenced from style.css.

### Top bar

- Position: top
- Height: 32px
- Starts to the right of the top-left corner (margin-left: 48px).
- Role: workspace switching + status.
- Left side: workspace tabs (1–5). Click or Super+number to switch. Current workspace is highlighted.
- Right side (right to left): clock, tray, network status, volume.
- Volume and network use the icon set (vol, mute, wifi, eth, down). Volume click toggles mute (wpctl).
- No launchers on the top bar. Launchers stay on Spots.

### Behaviour notes

- Both bars start with `exec waybar` in the Sway config.
- No XWayland, no Pulse shim. Volume module uses the PipeWire path.
- Theming stays minimal until Phase 1. Dark background, light text, clear active workspace.
- Keyboard remains the primary way to launch tools. The dock is the mouse fallback.
- Running-tool marker on Spots (white left edge + lighter fill when focused) is suggested only, not yet confirmed.

## Core components

| Piece | Choice | Notes |
|-------|--------|-------|
| Compositor | Sway | Wayland only. No XWayland unless forced later. |
| Dock / sidebar | Spots (waybar left) | Left dock called Spots. Icon launchers for tools. |
| Top bar | waybar top | Workspace tabs on the left of the top bar. Clock, volume, network, tray on the right. Same bar, Ubuntu-style. |
| Sound | PipeWire + WirePlumber | Native only. No pipewire-pulse. |
| Audio mixer | wiremix | Rust TUI mixer for PipeWire. Volumes, routing, devices. Apache-2.0/MIT. https://github.com/tsowell/wiremix |
| Video player | MagPlay | Existing Rust frame-accurate player. Needs a thin wrapper so it can open a file directly from the desktop. |
| Photo viewer | sriv | Rust, winit + wgpu, native Wayland, GPU-accelerated, vim-style keys, thumbnail grid. https://github.com/dllu/sriv |
| Text editor | notepad | Simple graphical editor (Rust + egui). Used for config files. https://github.com/MarketKernel/notepad |
| File manager | rodeo | Dual-pane Rust TUI, Apache-2.0, Norton/MC inspired with Vim-style keys. https://github.com/lordgreg/rodeo |
| Resource monitor | bottom (btm) | Rust TUI system monitor with graphs. MIT. https://github.com/ClementTsang/bottom |
| SSH / remote sessions | essh | Rust TUI SSH workspace with persistent tmux sessions. MIT. https://github.com/matthart1983/essh |
| Window switcher | alttab | Pure Rust, MIT, no GTK. MRU overlay for Sway. https://github.com/e-gautier/alttab |
| Settings | Small TUI | Lists the relevant config files. Enter opens the chosen one in notepad. |
| Proxy encode | VA-API for now | Keep until Vulkan video encode is stable and reliable on the AMD cards. Then migrate and drop VA-API. |
| Network | Nexus | Rust TUI for NetworkManager. Keyboard-first, D-Bus direct, Wayland-friendly. https://github.com/CPT-Dawn/Nexus |
| Clipboard | wl-clipboard | Wayland native. |
| Remote desktop | WireGuard + wayvnc or RustDesk | Decide later. |
| Web | Firefox | Ubuntu package. Super+f. |
| Email | Thunderbird | Ubuntu package. Super+t. |

## ISO and kernel choice

Custom ISO based on Ubuntu Server 26.04. See `iso/` for the autoinstall configs and build notes.

Two boot menu entries on the ISO:

- **Serval – HWE/desktop kernel** — `kernel.flavor: hwe` + OEM packages. Recommended for management machines and Magvault clients.
- **Serval – Server kernel** — `kernel.flavor: generic`, no OEM. For machines that should stay on the GA track.

Both install the same Serval packages. Power-profiles-daemon is enabled; further tunes can be added as late-commands.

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
- Thunderbird (email)
- Nexus
- wiremix
- Settings (TUI list of config files)
- alttab (Alt+Tab switcher)

## Phases

**Phase 0 – Skeleton**
- Minimal package list.
- Sway config that starts a usable session.
- Spots (waybar left) + top bar (workspaces, clock, widgets) with icons.
- PipeWire working for sound.
- Nexus, wiremix, sriv, notepad, rodeo, bottom, essh, and alttab available.
- MagPlay wrapper for direct open.
- Settings TUI that opens configs in notepad.
- Clipboard working.

**Phase 1 – Polish**
- Keybinds for common tasks.
- Basic theming so it doesn’t look raw.
- Confirm or drop the running-tool marker on Spots.

**Phase 2 – Remote and encode path**
- Remote desktop method locked in and tested.
- Document VA-API packages needed for Magvault encode.
- Note the Vulkan video migration point.

**Phase 3 – Packaging**
- Fork the third-party tools, test the source, package the tested forks into the self-hosted apt repo.
- Meta-package or install script that pulls Ubuntu packages + the self-hosted repo and installs the Serval configs.
- Keep it reversible.
- Custom ISO with kernel choice (HWE vs generic).

## Decisions

- 2026-12-24: The top-left corner (48x32) belongs to neither bar. Spots starts below it. The top bar starts to its right.
- 2026-12-24: The settings launcher is a small TUI.
- 2026-12-24: Spots and the bar widgets get icons (set in `docs/mockups/icons/`). Replaces single letters. Tray apps bring their own icons.
- 2026-12-24: Running-tool marker on Spots is suggested only: white left edge on a running tool, lighter fill on the focused one. Not yet confirmed.
- 2026-12-24: ISO offers HWE/desktop kernel vs generic/server kernel at boot. HWE recommended for management and Magvault clients.
- 2026-12-24: alttab locked in as the window switcher (MIT, pure Rust, no GTK).
- 2026-12-24: Self-hosted apt repo (reprepro) replaces Launchpad. Build script in `scripts/build-from-github.sh`.
- 2026-12-24: Thunderbird added as default email client alongside Firefox. Super+t.
- 2026-12-24: The logo is a serval called Spotty. Two poses, seated and pouncing. SVGs in `docs/logo/`.

## Open decisions

- How closely Spots needs to match Ubuntu’s dock behaviour.
- Remote desktop method.
- Whether the session auto-starts or is started on demand.
- Exact form of the MagPlay wrapper (shell vs small Rust binary).
- Confirm the running-tool marker on Spots.
- Foot and notepad theme (plan has none).
- Exit bar (swaynag) colours.

## Non-goals

- Full desktop environment.
- Running on the headless production servers.
- Supporting X11 or PulseAudio apps long-term.
- Replacing the Macs used by editors and admin.
