#!/usr/bin/env bash
# Build a .deb from a GitHub repository (Rust projects).
# Usage: ./build-from-github.sh <owner/repo> [ref] [package-name]
#
# Requires: git, cargo, cargo-deb (or dpkg-deb), build-essential
# Install cargo-deb once: cargo install cargo-deb

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <owner/repo> [ref] [package-name]"
  exit 1
fi

REPO="$1"
REF="${2:-main}"
PKG_NAME="${3:-}"

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

cd "$WORKDIR"
git clone --depth 1 --branch "$REF" "https://github.com/${REPO}.git" src
cd src

if [[ -z "$PKG_NAME" ]]; then
  # Try to read name from Cargo.toml
  if [[ -f Cargo.toml ]]; then
    PKG_NAME=$(grep -m1 '^name' Cargo.toml | cut -d'"' -f2)
  else
    PKG_NAME=$(basename "$REPO")
  fi
fi

echo "Building $PKG_NAME from $REPO@$REF"

if [[ -f Cargo.toml ]]; then
  cargo build --release
  if command -v cargo-deb >/dev/null 2>&1; then
    cargo deb --no-build
    DEB=$(find target/debian -name '*.deb' | head -n1)
  else
    echo "cargo-deb not found. Install with: cargo install cargo-deb"
    echo "Or package the binary in target/release/ manually."
    exit 1
  fi
else
  echo "No Cargo.toml found. This script currently supports Rust projects."
  exit 1
fi

if [[ -n "$DEB" && -f "$DEB" ]]; then
  cp "$DEB" "$OLDPWD/"
  echo "Built: $OLDPWD/$(basename "$DEB")"
else
  echo "No .deb produced"
  exit 1
fi
