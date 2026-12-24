# Serval session mockups

Source: `PLAN.md` (Bars), `docs/MANUAL.md`, `config/`. Nothing here is new design. Where the plan is silent, it is listed under Open points.

Screen size drawn: 1440x810. Bars are at true pixel size (Spots 48px, top bar 32px). Dark theme from `config/waybar/style.css`. Single letters, no icons.

Canvas: https://claude.ai/artifact/3pdvwNpis6pjkfRU85EkcQ

## Screens

| Screen | What it shows |
|--------|---------------|
| Desktop, workspace 1 | Top bar and Spots with one foot terminal. Workspace 1 highlighted. |
| Bars: states and Spots | Top bar as ethernet, Wi-Fi, muted, network down. Spots with tooltip, click command and Super key per button. |
| Exit confirmation | `Super+Shift+e` shows the swaynag bar "Exit Serval?" with Yes. |
| Settings | `Super+,` lists the config files. Enter opens the chosen one in notepad. |
| Help | `F1` opens `MANUAL.md` in foot with less. |

## Layout

```
+--+-----------------------------------------------------------+
|  | 1 2 3 4 5                      vol   net   tray   clock    |  32px
|M +-----------------------------------------------------------+
|S |                                                           |
|F |                      workspace                            |
|T |                                                           |
|W |                                                           |
|N |                                                           |
|A |                                                           |
|I |                                                           |
|P |                                                           |
|C |                                                           |
|? |                                                           |
+--+-----------------------------------------------------------+
48px
```

## Spots (top to bottom)

| Button | Tooltip | Key |
|--------|---------|-----|
| M | Magvault | Super+m |
| S | Vitalstatistix | Super+s |
| F | Files (rodeo) | Super+e |
| T | Terminal | Super+Return |
| W | Firefox | Super+f |
| N | Network (Nexus) | Super+n |
| A | Audio (wiremix) | Super+a |
| I | Photos (sriv) | Super+i |
| P | Video (MagPlay) | Super+p |
| R | Resources (bottom) | Super+r |
| O | SSH (essh) | Super+o |
| C | Settings | Super+, |
| ? | Help | F1 |

## Top bar

- Left: workspace tabs 1 to 5. Current one is highlighted.
- Right, left to right: volume, network, tray, clock.
- Volume: percent, or `M` when muted. Click toggles mute.
- Network: essid, `E` for ethernet, `x` when down.
- Clock: `HH:MM`. Tooltip shows the date.

## Decisions (2026-12-24)

1. The top-left corner (48x32) belongs to neither bar. It is drawn empty. Spots starts below it. The top bar starts right of it.
2. The Settings launcher is a small TUI. Drawn as a list in foot.
3. Running tools on Spots: suggested. A white 3px edge on the left of a running tool's button. The focused tool also gets the lighter fill (`#555`), like the current workspace tab.
4. Volume and network need an icon set. Drawn as 16px line icons: volume, muted, Wi-Fi, ethernet, network down.
5. The tray needs icons. Tray apps bring their own. Two placeholder slots are drawn.

6. Firefox uses a fox kit head. Resources is a bar chart. SSH is a server stack.
7. Icon set drawn for Spots and the bar widgets. 24px grid, 1.75 line, one grey. SVGs are in `docs/mockups/icons/`. Spots now shows icons, not letters. The plan still says single letters, so `PLAN.md` needs the change.

## Open points

These are the owner's to decide.

1. Confirm the drawn icon set, or swap in a library. The `PLAN.md` line "no icons for now (single letters)" needs updating.
2. Confirm the running-tool marker in decision 3.
3. Foot and notepad theme. The plan has none. The mockup uses plain dark and light windows.
4. Exit bar. The mockup uses swaynag default warning colours.
5. Wofi menu (`Super+d`) is not drawn. Its list depends on installed apps.
