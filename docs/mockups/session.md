# Serval session mockups

Source: `PLAN.md` (Bars), `docs/MANUAL.md`, `config/`. Icons and corner gap are now reflected in the plan and waybar config.

Screen size drawn: 1440x810. Bars are at true pixel size (Spots 48px, top bar 32px). Dark theme from `config/waybar/style.css`. Spots uses the icon set in `config/waybar/icons/`.

Canvas: https://claude.ai/artifact/3pdvwNpis6pjkfRU85EkcQ

## Screens

| Screen | What it shows |
|--------|---------------|
| Desktop, workspace 1 | Top bar and Spots with one foot terminal. Workspace 1 highlighted. |
| Bars: states and Spots | Top bar as ethernet, Wi-Fi, muted, network down. Spots with tooltip, click command and Super key per button. |
| Exit confirmation | `Super+Shift+e` shows the swaynag bar "Exit Serval?" with Yes. |
| Settings | `Super+,` lists the config files in a small TUI. Enter opens the chosen one in notepad. |
| Help | `Super+F1` opens `MANUAL.md` in foot with less. |

## Layout

```
+--+-----------------------------------------------------------+
|  | 1 2 3 4 5                      vol   net   tray   clock    |  32px
|  +-----------------------------------------------------------+
|M |                                                           |
|S |                      workspace                            |
|F |                                                           |
|T |                                                           |
|W |                                                           |
|B |                                                           |
|N |                                                           |
|A |                                                           |
|I |                                                           |
|P |                                                           |
|R |                                                           |
|O |                                                           |
|C |                                                           |
|? |                                                           |
+--+-----------------------------------------------------------+
48px
```

The top-left 48x32 corner is empty. Spots starts below it. The top bar starts to its right.

## Spots (top to bottom)

| Icon | Tooltip | Key |
|------|---------|-----|
| magvault | Magvault | Super+m |
| stix | Vitalstatistix | Super+s |
| files | Files (rodeo) | Super+e |
| term | Terminal | Super+Return |
| firefox (fox kit) | Firefox | Super+f |
| thunderbird | Thunderbird | Super+t |
| network | Network (Nexus) | Super+n |
| audio | Audio (wiremix) | Super+a |
| photos | Photos (swayimg) | Super+i |
| video | Video (MagPlay) | Super+p |
| resources | Resources (bottom) | Super+r |
| ssh | SSH (essh) | Super+o |
| settings | Settings | Super+, |
| help | Help | Super+F1 |

## Top bar

- Left: workspace tabs 1 to 5. Current one is highlighted.
- Right, left to right: volume, network, tray, clock.
- Volume and network use the icon set (vol, mute, wifi, eth, down).
- Clock: `HH:MM`. Tooltip shows the date.

## Decisions (2026-12-24)

1. The top-left corner (48x32) belongs to neither bar. It is drawn empty. Spots starts below it. The top bar starts right of it. Synced in waybar config (margin-top on Spots; Spots itself pushes the top bar right).
2. The Settings launcher is a small TUI. Drawn as a list in foot.
3. Running tools on Spots: suggested. A white 3px edge on the left of a running tool's button. The focused tool also gets the lighter fill (`#555`), like the current workspace tab. Not yet confirmed.
4. Volume and network use the icon set. Drawn as 16px line icons.
5. The tray needs icons. Tray apps bring their own. Two placeholder slots are drawn.
6. Firefox uses a fox kit head. Resources is a bar chart. SSH is a server stack.
7. Icon set drawn for Spots and the bar widgets. 24px grid, 1.75 line, one grey. SVGs are in `config/waybar/icons/`. Synced into PLAN.md and waybar style.css.
8. Thunderbird added next to Firefox. Envelope-style icon. Super+t.

## Open points

These are the owner's to decide.

1. Confirm the running-tool marker in decision 3.
2. Foot and notepad theme. The plan has none. The mockup uses plain dark and light windows.
3. Exit bar. The mockup uses swaynag default warning colours.
4. Wofi menu (`Super+d`) is not drawn. Its list depends on installed apps.
