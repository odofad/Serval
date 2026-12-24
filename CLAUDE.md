# Working on Serval

- Start with `PLAN.md` (scope, decisions, phases) and `docs/MANUAL.md` (user-facing behaviour and shortcuts).
- Work on `dev2`. `main` is the clean public branch: no plan, rulebooks, tests or build files. Never merge `dev` into `main`. See the commit rulebook, section 7.
- House style: `docs/coding-rulebook.md`, `docs/commit-rulebook.md`. Plain, short sentences. One logical change per commit.
- Configs live under `config/`. Update `docs/MANUAL.md` in the same change when keybinds or visible behaviour change.
- Where Rust code is written: `cargo fmt` and `cargo clippy --all-targets -- -D warnings` before every commit.
- Stay on the modern stack: Wayland, PipeWire (no Pulse shim), Vulkan. No X11 or legacy paths unless temporarily required and documented in PLAN.md.
- Scope is management machines, Magvault clients, and Magvault servers that want a desktop. Headless servers do not use Serval. Editors and admin staff stay on Macs.
- Decisions go into `PLAN.md` with their date. Open points are the owner's to decide: ask, don't guess.

## Bug reports and test results

- Bots report bugs as Forgejo issues labelled `bot` + `bug`, never as GitHub issues.
- Each failed test step becomes one Forgejo issue labelled `test-failure`, with the plan step id, commit and host, and a link to the evidence.
- Full test reports, screenshots and logs go to odofad/test-evidence, never into the code repo or the issue.
- Fixes reference the issue (`fixes #N`).
- Work happens on dev2, never directly on dev or main.
