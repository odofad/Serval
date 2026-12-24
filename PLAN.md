# Serval Plan

Light desktop session for management machines and Magvault dedicated clients.

## Scope

- Runs on Ubuntu Server 26.04.
- Only for management computers and Magvault clients. Headless servers stay headless.
- Editors and admin staff stay on Macs.
- Modern stack only: Sway (Wayland), PipeWire (no Pulse shim), Vulkan, Rust tools. No X11, no legacy acceleration paths unless temporarily required.

## Core components

| Piece | Choice | Notes |
|-------|--------|-------|
| Compositor | Sway | Wayland only. No XWayland unless forced later. |
| Dock / sidebar | Spots (waybar) | The dock is called Spots. Styled to cover basic Ubuntu dock workflow. Launchers for tools. |
| Sound | PipeWire + WirePlumber | Native only. No pipewire-pulse. |
| Audio mixer | wiremix | Rust TUI mixer for PipeWire. Volumes, routing, devices. Apache-2.0/MIT. https://github.com/tsowell/wiremix |
| Video player | MagPlay | Existing Rust frame-accurate player. Needs a thin wrapper so it can open a file directly from the desktop. |
| Photo viewer | sriv | Rust, winit + wgpu, native Wayland, GPU-accelerated, vim-style keys, thumbnail grid. https://github.com/dllu/sriv |
| Proxy encode | VA-API for now | Keep until Vulkan video encode is stable and reliable on the AMD cards. Then migrate and drop VA-API. |
| Network | Nexus | Rust TUI for NetworkManager. Keyboard-first, D-Bus direct, Wayland-friendly. https://github.com/CPT-Dawn/Nexus |
| Clipboard | wl-clipboard | Wayland native. |
| File manager | TBD (MC or Rust TUI) | Dual-pane preferred eventually. Start simple. |
| Remote | WireGuard + wayvnc or RustDesk | Decide later. |

## What it launches

- Magvault (TUI)
- MagPlay (via wrapper for direct file open)
- sriv (photo viewer)
- Vitalstatistix
- Terminal
- Firefox (for web UIs)
- File manager
- Nexus
- wiremix

## Phases

**Phase 0 – Skeleton**
- Minimal package list.
- Sway config that starts a usable session.
- Spots (waybar) config with basic sidebar look and launchers.
- PipeWire working for sound.
- Nexus, wiremix, and sriv available.
- MagPlay wrapper for direct open.
- Clipboard working.

**Phase 1 – File manager and polish**
- Pick and integrate file manager.
- Keybinds for common tasks.
- Basic theming so it doesn’t look raw.

**Phase 2 – Remote and encode path**
- Remote access method locked in and tested.
- Document VA-API packages needed for Magvault encode.
- Note the Vulkan video migration point.

**Phase 3 – Packaging**
- Install script or meta-package so a fresh Ubuntu Server can become a Serval client with one command.
- Keep it reversible.

## Open decisions

- Exact file manager (Midnight Commander vs a Rust one like xplr/felix/superfile vs custom).
- How closely Spots needs to match Ubuntu’s dock behaviour.
- Remote method.
- Whether the session auto-starts or is started on demand.
- Exact form of the MagPlay wrapper (shell vs small Rust binary).

## Non-goals

- Full desktop environment.
- Running on the headless production servers.
- Supporting X11 or PulseAudio apps long-term.
- Replacing the Macs used by editors and admin.
