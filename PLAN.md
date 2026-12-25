# Serval Plan

Light desktop session for management machines, Magvault clients and Magvault servers that want a screen.

## Scope

- Runs on Ubuntu Server 26.04.
- For management computers, Magvault clients, and Magvault servers that want a desktop. Every Serval machine gets the desktop.
- Headless servers do not use Serval: they run plain Ubuntu Server with Magvault installed on it.
- Editors and admin staff stay on Macs.
- Serval owns the desktop on Magvault clients and logging stations: Sway, graphics drivers, PipeWire, fonts, terminal and login. Magvault and MagPlay install on top of it.
- Modern stack only: Sway (Wayland), PipeWire (Pulse shim only if Firefox or Thunderbird needs it), Vulkan, Rust tools. No X11, no legacy acceleration paths unless temporarily required.

## Packaging

- Everything goes through the package manager. No cargo install, no manual builds, no shortcuts on a production machine.
- Primary: **apt** (Ubuntu packages + a self-hosted apt repository).
- Optional fallback only if a tool cannot be packaged for apt: snap or flatpak.
- Use Ubuntu packages wherever possible (sway, waybar, pipewire, wireplumber, network-manager, firefox, thunderbird, ffmpeg, rsync, sqlite, mesa-vulkan-drivers, etc.).
- Self-hosted apt repo (reprepro) replaces Launchpad for the whole suite, not only Serval. It carries source packages too. See `docs/apt-repo.md`.
- Package the suite tools (magvault, magplay, stix, and any Serval-specific helpers) into the self-hosted repo.
- Third-party Rust tools (Nexus, wiremix, notepad, rodeo, bottom, essh, alttab): fork them into the odofad org, test the source, then package the tested forks into the self-hosted repo.
- `scripts/build-from-github.sh` builds a .deb from a GitHub repo (Rust projects, uses cargo-deb).

## Bars

Two waybar instances. Both are always visible. Dark, minimal. Spots and bar widgets use the icon set in `config/waybar/icons/` (24px line icons). Scale later if needed.

### Spots (left dock)

- Position: left
- Width: 48px
- Starts below the top-left corner (margin-top: 32px). The 48x32 corner belongs to neither bar.
- Role: launchers only. No workspace indicators, no status.
- Order (top to bottom), icons from `config/waybar/icons/`:
  1. magvault — Magvault
  2. stix — Vitalstatistix
  3. files — Files (rodeo)
  4. term — Terminal
  5. firefox — Firefox (fox kit)
  6. thunderbird — Thunderbird
  7. network — Network (Nexus)
  8. audio — Audio (wiremix)
  9. photos — Photos (swayimg)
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
- Starts to the right of the top-left corner. Spots reserves those 48px, so the top bar needs no margin.
- Role: workspace switching + status.
- Left side: workspace tabs (1–5). Click or Super+number to switch. Current workspace is highlighted.
- Right side (right to left): clock, tray, network status, volume.
- Volume and network use the icon set (vol, mute, wifi, eth, down). Volume click toggles mute (wpctl).
- No launchers on the top bar. Launchers stay on Spots.

### Behaviour notes

- Both bars start with `exec waybar` in the Sway config. A `bar` block as well would draw them twice.
- No XWayland. The volume module uses the PipeWire path, never the Pulse shim.
- Theming stays minimal until Phase 8. Dark background, light text, clear active workspace.
- Keyboard remains the primary way to launch tools. The dock is the mouse fallback.
- Running-tool marker on Spots (white left edge + lighter fill when focused) is suggested only, not yet confirmed.

## Core components

| Piece | Choice | Notes |
|-------|--------|-------|
| Compositor | Sway | Wayland only. No XWayland unless forced later. |
| Dock / sidebar | Spots (waybar left) | Left dock called Spots. Icon launchers for tools. |
| Top bar | waybar top | Workspace tabs on the left of the top bar. Clock, volume, network, tray on the right. Same bar, Ubuntu-style. |
| Sound | PipeWire + WirePlumber | Native first. pipewire-pulse only if Firefox or Thunderbird has no sound without it. |
| Audio mixer | wiremix | Rust TUI mixer for PipeWire. Volumes, routing, devices. Apache-2.0/MIT. https://github.com/tsowell/wiremix |
| Video player | MagPlay | Existing Rust frame-accurate player. Needs a thin wrapper so it can open a file directly from the desktop. |
| Photo viewer | swayimg | Ubuntu package. MIT, C, native Wayland, thumbnail gallery, reads camera RAW through LibRaw. Draws on the CPU. Its default Shift+Delete key deletes the photo from disk: Serval's config must turn that off. https://github.com/artemsen/swayimg |
| Login screen | greetd + tuigreet | Ubuntu packages, both Rust. Starts Sway after login. |
| Text editor | notepad | Simple graphical editor (Rust + egui). Used for config files. https://github.com/MarketKernel/notepad |
| File manager | rodeo | Dual-pane Rust TUI, Apache-2.0, Norton/MC inspired with Vim-style keys. https://github.com/lordgreg/rodeo |
| Resource monitor | bottom (btm) | Rust TUI system monitor with graphs. MIT. https://github.com/ClementTsang/bottom |
| SSH / remote sessions | essh | Rust TUI SSH workspace with persistent tmux sessions. MIT. https://github.com/matthart1983/essh |
| Window switcher | alttab | Packaged as `serval-alttab`: Ubuntu has an unrelated X11 package called alttab. Pure Rust, MIT, no GTK. MRU overlay for Sway. https://github.com/e-gautier/alttab |
| Settings | Small TUI | Lists the relevant config files. Enter opens the chosen one in notepad. |
| Proxy encode | VA-API for now | Keep until Vulkan video encode is stable and reliable on the AMD cards. Then migrate and drop VA-API. |
| Network | Nexus | Rust TUI for NetworkManager. Keyboard-first, D-Bus direct, Wayland-friendly. https://github.com/CPT-Dawn/Nexus |
| Clipboard | wl-clipboard | Wayland native. |
| Remote desktop | WireGuard + wayvnc or RustDesk | Decide later. |
| Web | Firefox | Ubuntu package. Super+f. |
| Email | Thunderbird | Ubuntu package. Super+t. |

## Installer

Two steps: Ubuntu's own installer for the machine, then `serval-setup` for our programs.

### Step 1: the ISO

Based on Ubuntu Server 26.04. We do not modify Ubuntu's installer, only its settings file.

| Screen | Serval ISO |
|--------|------------|
| Keyboard, network | Ask |
| Disk and volume setup | Always ask. Nothing is preselected in our settings file. |
| Name, hostname, user, password | Ask. No default password or hostname. |
| SSH | Ask. Off by default. |
| Ubuntu Pro, extra snaps | Skip |

- Installs the desktop and login screen on every machine.
- One boot entry, HWE kernel, for every role.
- Works with no internet. The ISO carries our packages and the Ubuntu packages they need, and copies them to the installed disk as a local apt source, so step 2 works after the ISO is removed.
- The self-hosted apt repo is set up too, for updates once the machine is online.

### Step 2: serval-setup

A small TUI with tick boxes. Opens in a terminal at the first login. Can be run again later to add or remove programs. Also works on an existing Ubuntu Server 26.04 machine.

- Roles come first. Any mix can be ticked:
  - **Magvault server**: magvault and what it needs (ZFS tools, rsync, ffmpeg).
  - **Magvault client**: magvault, magplay.
  - **Management**: stix, essh and the admin tools.
- Then the programs, already ticked to match the roles. Only programs we bundle are listed.
- serval-setup installs packages. It never creates, formats or adopts a data pool: that is Magvault's own install screen (Magvault D17).
- Server and client on one machine: the server runs as the `magvault` user, the client as the person who logs in, each with its own config. The client reaches the server over SSH like any other client. To be confirmed by a test in Magvault.

## What it launches

- Magvault (TUI)
- MagPlay (via wrapper for direct file open)
- swayimg (photo viewer)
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

In build order. Each phase needs the one before it.

**Phase 1 – Base desktop** (configs done, real-machine test open)
- Done: Sway, Spots, top bar, icons, shortcuts, copy and paste, volume widget, screen lock, photo viewer, package list.
- Test on a real machine: display, two monitors, sound, Wi-Fi, lock and unlock, sleep.
- Find out if Firefox and Thunderbird need pipewire-pulse.

**Phase 2 – Safe installer files**
- Remove the two old autoinstall files. They can erase the largest disk without asking and carry a public password hash.

**Phase 3 – Serval packages**
- `serval-session`: the configs, icons and manual, in system folders.
- `serval-desktop`: pulls in the Ubuntu packages and `serval-session`. Removing both undoes the install.
- Login screen (greetd + tuigreet).

**Phase 4 – Apt repo**
- Set up the self-hosted repo, signed, with source packages.
- Suite first: Magvault, MagPlay, Vitalstatistix.

**Phase 5 – Other tools**
- Fork, test and package Nexus, wiremix, rodeo, notepad, bottom, essh and `serval-alttab`.
- Nexus needs Ubuntu's `rustc-1.97` to build, and our package must add its systemd files.
- Alt+Tab key, once `serval-alttab` is packaged.

**Phase 6 – Serval's own tools**
- MagPlay wrapper for direct open.
- Settings TUI that opens configs in notepad.

**Phase 7 – Setup and ISO**
- `serval-setup`: roles and programs.
- The ISO: interactive, offline, one kernel.

**Phase 8 – Polish and remote**
- Theme for foot, notepad and the exit bar.
- Confirm or drop the running-tool marker on Spots.
- Remote desktop method locked in and tested.
- Document VA-API packages needed for Magvault encode. Package: `mesa-va-drivers`.
- Note the Vulkan video migration point.

## Decisions

- 2026-12-24: The top-left corner (48x32) belongs to neither bar. Spots starts below it. The top bar starts to its right.
- 2026-12-24: The settings launcher is a small TUI.
- 2026-12-24: Spots and the bar widgets get icons (set in `config/waybar/icons/`). Replaces single letters. Tray apps bring their own icons.
- 2026-12-24: Running-tool marker on Spots is suggested only: white left edge on a running tool, lighter fill on the focused one. Not yet confirmed.
- 2026-12-24: alttab locked in as the window switcher (MIT, pure Rust, no GTK).
- 2026-12-24: Self-hosted apt repo (reprepro) replaces Launchpad. Build script in `scripts/build-from-github.sh`.
- 2026-12-24: Thunderbird added as default email client alongside Firefox. Super+t.
- 2026-12-24: The logo is a serval called Spotty. Two poses, seated and pouncing. SVGs in `docs/logo/`.
- 2026-12-24: Serval owns the desktop on Magvault clients and logging stations. Magvault and MagPlay install on top. Replaces MagPlay's note that the logging station is Magvault's to set up.
- 2026-12-24: The self-hosted apt repo serves the whole suite. `ppa:odofad/stable` is retired once every machine has moved.
- 2026-12-24: pipewire-pulse is allowed only if it is needed. Test Firefox and Thunderbird without it first. Everything else stays on native PipeWire or ALSA.
- 2026-12-24: sriv dropped: its repo has no licence, so it cannot be redistributed. swayimg replaces it.
- 2026-12-24: Serval machines get a login screen (greetd + tuigreet). No automatic login. Replaces "start sway from a TTY".
- 2026-12-24: The installer stays interactive, with Ubuntu's own disk and volume setup.
- 2026-12-24: Our programs are chosen in serval-setup at first start, not in Ubuntu's services screen, which can only list snaps from the Snap Store.
- 2026-12-24: Roles are tick boxes: server, client, or both. Management is a third role.
- 2026-12-24: Every Serval machine gets the desktop, servers too. A headless server is plain Ubuntu Server plus Magvault, without Serval.
- 2026-12-24: Login opens the desktop. Magvault does not start by itself: it is one click away on Spots.
- 2026-12-24: Our alttab package is called `serval-alttab`.
- 2026-12-24: The ISO works offline.
- 2026-12-24: The kernel menu is dropped. HWE kernel only. Replaces the HWE vs generic choice made earlier the same day.
- 2026-12-24: Development happens on the `dev` branch, with the plan, rulebooks, tests and build files. `main` holds only what the public needs. Development moves to a private git server later.

## Open decisions

- How closely Spots needs to match Ubuntu’s dock behaviour.
- Remote desktop method.
- Exact form of the MagPlay wrapper (shell vs small Rust binary).
- Confirm the running-tool marker on Spots.
- Foot and notepad theme (plan has none).
- Exit bar (swaynag) colours.

## Non-goals

- Full desktop environment.
- Headless servers.
- Supporting X11 or PulseAudio apps long-term.
- Replacing the Macs used by editors and admin.
