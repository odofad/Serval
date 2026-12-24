#!/usr/bin/env bash
# Build a .deb from a GitHub repository (Rust projects).
# The .deb lands in the folder the script is run from.
#
# Usage: build-from-github.sh <owner/repo> [ref] [package]
#   ref      branch, tag or full commit hash (default: the repo's default branch).
#            Use a reviewed commit for anything that goes into the apt repo.
#   package  which package to build, for a repo that holds several (Nexus: nexus)
#
# Requires: git, cargo, cargo-deb, build-essential
# On the build machine only, once: cargo install --locked cargo-deb
#
# Each repo keeps one build folder in ~/.cache/serval-build, reused by the next build.

set -euo pipefail

fail() {
  echo "$1" >&2
  exit 1
}

[[ $# -ge 1 && $# -le 3 ]] || fail "Usage: $0 <owner/repo> [ref] [package]"

repo="$1"
ref="${2:-HEAD}"
package="${3:-}"
out_dir="$PWD"

[[ "$repo" =~ ^[A-Za-z0-9_-][A-Za-z0-9_.-]*/[A-Za-z0-9_-][A-Za-z0-9_.-]*$ ]] || fail "Not an owner/repo name: $repo"
[[ "$ref" != -* ]] || fail "Not a branch, tag or commit: $ref"
command -v cargo-deb >/dev/null || fail "cargo-deb not found. Install it with: cargo install --locked cargo-deb"

build_dir="${XDG_CACHE_HOME:-$HOME/.cache}/serval-build/$repo"
mkdir -p "$build_dir"
cd "$build_dir"

# Fetch rather than clone --branch, which does not take a commit hash.
git init -q
git fetch -q --depth 1 "https://github.com/${repo}.git" "$ref"
git checkout -q --force FETCH_HEAD

[[ -f Cargo.toml ]] || fail "No Cargo.toml in $repo. This script only builds Rust projects."
# cargo-deb would leave out what debian/ adds: users, services, cron jobs, man pages.
[[ ! -d debian ]] || fail "$repo has its own debian/ folder. Build it with dpkg-buildpackage instead."

echo "Building $repo at $(git rev-parse HEAD)"
args=(--locked --output "$out_dir")
[[ -z "$package" ]] || args+=(--package "$package")
cargo deb "${args[@]}"
