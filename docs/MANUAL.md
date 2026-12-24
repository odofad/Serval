# Serval Operational Manual

The desktop for management machines, Magvault clients, and Magvault servers with a screen.

## Starting Serval

From a TTY:
```bash
sway
```

PipeWire, WirePlumber and the bars start automatically. The screen locks before the machine sleeps.

## Bars

- **Left dock (Spots)** — icon launchers for the tools. Starts below the top-left corner.
- **Top bar** — workspace tabs on the left, volume / network / tray / clock on the right. Starts to the right of the top-left corner.
- Icons live in `~/.config/waybar/icons/`.

## Keyboard shortcuts

Mod is Super (the Windows key).

### Session
| Shortcut | Action |
|----------|--------|
| Super+Return | Terminal (foot) |
| Super+d | Application menu (wofi) |
| Super+Shift+q | Close focused window |
| Super+Escape | Lock the screen |
| Super+Shift+e | Exit Serval (asks for confirmation) |

### Focus and move
| Shortcut | Action |
|----------|--------|
| Super+h | Focus left |
| Super+j | Focus down |
| Super+k | Focus up |
| Super+l | Focus right |
| Super+Shift+h | Move window left |
| Super+Shift+j | Move window down |
| Super+Shift+k | Move window up |
| Super+Shift+l | Move window right |

### Workspaces
| Shortcut | Action |
|----------|--------|
| Super+1 | Workspace 1 |
| Super+2 | Workspace 2 |
| Super+3 | Workspace 3 |
| Super+4 | Workspace 4 |
| Super+5 | Workspace 5 |
| Super+Shift+1 to 5 | Move the focused window to that workspace |

You can also click the numbers on the top bar.

### Tools
| Shortcut | Action |
|----------|--------|
| Super+m | Magvault |
| Super+s | Vitalstatistix |
| Super+n | Network (Nexus) |
| Super+a | Audio (wiremix) |
| Super+p | Video (MagPlay) |
| Super+i | Photos (swayimg), from `~/Pictures` |
| Super+r | Resources (bottom) |
| Super+o | SSH (essh) |
| Super+, | Settings |
| Super+f | Firefox |
| Super+t | Thunderbird |
| Super+e | File manager (rodeo) |

### Clipboard
| Shortcut | Action |
|----------|--------|
| Super+c | Copy the selection |
| Super+v | Paste |

### Help
| Shortcut | Action |
|----------|--------|
| Super+F1 | Open this manual |

Plain F1 goes to the focused program. Magvault, Vitalstatistix and essh open their own help with it.

## Tools

Some of these are not packaged yet. Their buttons and shortcuts do nothing until the program is installed.

- **Magvault** — media pipeline TUI
- **MagPlay** — video player (via wrapper)
- **swayimg** — photo viewer. Shows thumbnails first; Enter opens a photo. It cannot delete photos: Serval turns that key off
- **notepad** — text editor used by Settings
- **rodeo** — dual-pane file manager (Rust, Apache-2.0)
- **bottom** — resource monitor (Rust, MIT, graphs for CPU/memory/network/disk)
- **essh** — SSH workspace with persistent tmux sessions (Rust, MIT)
- **Nexus** — network manager TUI
- **wiremix** — audio mixer TUI
- **Settings** — small TUI that lists config files; Enter opens the chosen one in notepad
- **Firefox** — web UI access
- **Thunderbird** — email client

## Settings

Settings is a small TUI that shows the relevant config files. Select one and press Enter to open it in notepad.

Main configs live under `~/.config/sway/`, `~/.config/waybar/`, `~/.config/foot/` and `~/.config/swayimg/`.

## Sound

PipeWire + WirePlumber only. No PulseAudio compatibility layer.
Use wiremix (Super+a) for full control.

## Network

Use Nexus (Super+n) to manage connections.

## SSH / remote terminals

Use essh (Super+o) to manage SSH connections and persistent remote tmux sessions. Requires tmux on both the local machine and the remote hosts.

## Clipboard

Wayland native via wl-clipboard. Super+c and Super+v send Ctrl+Insert and Shift+Insert to the focused window, so they work in the terminal too. In a program that ignores them, use its own Ctrl+c and Ctrl+v.

## Stopping

Super+Shift+e (confirms) or switch to another TTY and kill the session.
