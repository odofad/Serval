# Serval

Light Wayland desktop for management computers, Magvault clients, and Magvault servers that want a screen.

Built on Ubuntu Server 26.04. Sway as the compositor. PipeWire for sound. Vulkan for video. Rust tools. No X11, no PulseAudio compatibility, no legacy graphics stack.

Headless servers do not use Serval: they run plain Ubuntu Server with Magvault. This is only for the boxes that have a person in front of them (or that you remote into) and that need to run Magvault, MagPlay, Vitalstatistix, and the rest of the suite.

The dock/sidebar is called **Spots**.

## Goals

- Minimal, modern stack only (Wayland, PipeWire, Vulkan, Rust).
- Spots (the dock) covers the basic Ubuntu workflow but stays efficient.
- Sound, video playback, and NetworkManager control.
- File manager (Midnight Commander or Rust equivalent).
- Cut/copy/paste that works.
- Remote access when needed (WireGuard + wayvnc or RustDesk).
- Tight package list. Nothing that turns the machine into full Ubuntu Desktop.

## Status

Just started. See [PLAN.md](PLAN.md).

## Licence

Apache License 2.0. Copyright 2026 Painted Dog TV (Pty) Ltd.
