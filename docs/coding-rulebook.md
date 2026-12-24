# Serval Coding Rulebook

This is the standing rulebook for Serval. It keeps the project readable, predictable, and easy to change.

Priority: **readable, predictable, and easy to modify**. Behaviour and scope rules in PLAN.md take precedence over style preferences when they conflict.

Serval is a light desktop session (Sway + waybar configs, packaging, thin wrappers and launchers) for management machines and Magvault clients. It is not a full desktop environment.

## 1. Tooling & Enforcement

- Where Rust code is written (wrappers, launchers, future tools), run `cargo fmt` and `cargo clippy --all-targets -- -D warnings` before every commit.
- Use a `rustfmt.toml` with `max_width = 120` and `use_small_heuristics = "Max"` so long lines are not needlessly reflowed.
- Prefer `#[expect(...)]` with a short comment over `#[allow(...)]` when suppressing a lint.
- Config files (Sway, waybar) are plain text. Keep them short and commented at the top.
- No CI yet. When it arrives it must fail on formatting or Clippy warnings for any Rust code.

## 2. Project Structure

```
config/
  sway/config
  waybar/config
  waybar/style.css
  waybar/icons/
  foot/foot.ini
  swayimg/config
docs/
  MANUAL.md
  packages.md
  coding-rulebook.md
PLAN.md
```

- Configs stay in `config/` and are copied to `~/.config/` on install.
- Thin wrappers and launchers (MagPlay wrapper, settings launcher) live as scripts or small Rust binaries. Prefer a single-file script until a binary is clearly better.
- Do not create a multi-crate workspace until there is a clear reason.
- `main` entry points stay short: parse args, dispatch.

## 3. Naming & Style

Follow the official Rust Style Guide and API Guidelines where Rust is used:

- Types, traits, enums: `UpperCamelCase`
- Functions, methods, modules, variables: `snake_case`
- Constants: `SCREAMING_SNAKE_CASE`
- Conversion methods: `as_` (cheap borrow), `to_` (expensive/owned), `into_` (consumes self)
- Getters: no `get_` prefix
- Prefer methods over free functions when there is a clear receiver
- Avoid boolean parameters that are hard to read at the call site; prefer an enum or named struct

Configs and scripts use clear, short names. Spots is the name of the left dock.

## 4. Error Handling

For any Rust code:

- Prefer the standard library. Avoid extra error crates unless they earn their place.
- Prefer `?` for propagation.
- Avoid `unwrap()` and `expect()` outside tests and true invariants. When using `expect`, the message must state the invariant.
- Never panic on operator error, missing files, or external tool failures.
- Add context at boundaries (file I/O, external commands) so messages are useful.

Scripts should exit non-zero on failure and print a short message to stderr.

## 5. Ownership & Borrowing

- Take `&str`, `&Path`, `&[T]` when the function does not need to store the value.
- Take ownership when the value is stored or transferred.
- Do not add `.clone()` just to satisfy the borrow checker. Restructure first. If a clone is intentional, make it obvious.

## 6. Documentation

- Module-level docs (`//!`) for any non-trivial Rust module.
- Comments explain **why**, not what the code does.
- The operational manual (`docs/MANUAL.md`) is the user-facing source of truth for shortcuts and behaviour. Update it in the same change when shortcuts or visible behaviour change.
- PLAN.md records decisions with dates.

## 7. Testing

- Unit tests live next to the code (`#[cfg(test)]`) when Rust code exists.
- Manual testing on a real Serval session is required for config and launcher changes.
- Prefer testing invariants over implementation details.
- One focused test that would have caught a real bug is more valuable than broad coverage of happy paths.

## 8. Change & Extensibility

- Prefer adding a new function, script or config section over modifying a large existing one when the change is orthogonal.
- Keep the public surface small. Internal details stay private.
- When behaviour documented in PLAN.md or MANUAL.md changes, update the docs in the same change.
- When you would write the second copy of a helper, extract it instead.
- Keep formatting, refactoring and feature changes in separate commits.
- Stay on the modern stack: Wayland, PipeWire (no Pulse shim), Vulkan. No X11 or legacy paths unless temporarily required and documented.

## 9. Logging & Observability

- Scripts and tools print short, clear messages.
- Distinguish operator-facing messages from internal diagnostics.
- Temporary debug output should be easy to remove.

## 10. Unsafe & External Commands

- Minimise `unsafe`. Every `unsafe` block needs a comment explaining the safety invariant.
- Prefer safe wrappers around external tools.
- Validate inputs before passing them to external commands.
- Treat filesystem and process output as untrusted.
- No shell injection. Quote or pass arguments safely.

## 11. Dependencies

- Add a dependency only when it earns its place.
- Prefer well-maintained crates with clear ownership and Apache-2.0 or MIT licenses.
- Pin versions in `Cargo.lock` when a Rust project exists.
- Review the features enabled for each dependency.
- External tools come from Ubuntu's packages or our own apt repo, never straight from upstream. Document the install command in `docs/packages.md`.

## 12. Configs

- Sway and waybar configs stay minimal.
- Comments at the top of each config file state what it is for.
- Keybinds are listed in MANUAL.md. Adding a keybind updates the manual in the same change.
- Two bars: left Spots (launchers), top bar (workspaces + widgets).

## 13. Size Limits

- Aim for functions under about 60 lines.
- Split anything over 100 (or explain why not).
- Keep config files short. Split only if they become hard to navigate.

## 14. Scope

- For management computers, Magvault clients, and Magvault servers that want a desktop.
- Headless servers do not use Serval.
- Editors and admin staff stay on Macs.
- Do not expand into a full desktop environment.

## 15. Checklist Before Merging

- [ ] `cargo fmt` and `cargo clippy` clean (when Rust code is present)
- [ ] MANUAL.md updated if shortcuts or visible behaviour changed
- [ ] PLAN.md updated if a decision changed
- [ ] No new `unwrap`/`expect` outside tests/invariants (when Rust code is present)
- [ ] Configs still minimal and commented
- [ ] Packages.md updated if a new external tool is required
- [ ] Stays on the modern stack (Wayland, PipeWire, no unnecessary legacy)

---

Adapted from the Magvault coding rulebook. Sources: Official Rust API Guidelines, Rust Style Guide, and the Magvault rulebooks.
