# Serval Commit Rulebook

Rules for commits to the Serval repo. The coding rulebook and PLAN.md take precedence if behaviour is involved.

## 1. One change per commit

- A commit does one thing: a feature, a set of related fixes, a docs update, or a config tweak.
- Formatting, refactoring and feature changes stay in separate commits.
- Do not mix a behaviour change with an unrelated cleanup.

## 2. Subject line

- Imperative mood, present tense: "Add …", "Fix …", "Update …", "Move …".
- Roughly 50–72 characters. Hard limit 72.
- No trailing period.
- Lowercase after the colon if a scope is used; capitalise the first word otherwise.
- Scope is optional. Use it when it helps: `docs:`, `config:`, `sway:`, `waybar:`.

Examples:
- `Add F1 help shortcut`
- `Update Spots with settings launcher`
- `docs: add operational manual`

## 3. Body

- Required when the subject alone does not say why, or when the change is non-trivial.
- Blank line between subject and body.
- Wrap at ~72 characters.
- Explain why and what the operator sees, not a line-by-line diff.
- Bullet lists are fine for related fixes in one commit.

## 4. What belongs in the same commit

- Code or config and the docs that describe its observable behaviour (MANUAL.md, PLAN.md).
- A new keybind and the manual update that lists it.
- A new external tool and the INSTALL.md install note.

## 5. What does not belong

- Secrets, keys, tokens, or local machine-specific paths.
- Generated files.
- A drive-by reformat of unrelated files.

## 6. Before the commit

- Manual test of the changed config or launcher on a Serval session when the change is user-visible.
- `cargo fmt` and `cargo clippy --all-targets -- -D warnings` are clean when Rust code is present.
- MANUAL.md updated if shortcuts or visible behaviour changed.

## 7. Push

- Push to `dev`. All work happens there.
- `main` is the public branch. It holds the README, licence, configs, logo, manual and install guide, nothing else.
- Never merge `dev` into `main`: that brings the development files back. Never merge `main` into `dev`: that deletes them.
- To publish a change, bring over the public files only, once it has been checked:

  ```bash
  git switch main
  git checkout dev -- README.md LICENSE config docs/INSTALL.md docs/MANUAL.md docs/logo
  git commit
  ```

  `git checkout` does not remove files that were deleted on `dev`. Delete those on `main` by hand.
- Do not force-push `main`.
