#!/bin/sh
# adlib installer for macOS and Linux (and Windows through WSL).
#
#   curl -fsSL https://github.com/limaresearch/adlib/releases/latest/download/install.sh | sh
#
# Environment:
#   ADLIB_VERSION      tag to install (e.g. v0.2.0); default: latest
#   ADLIB_INSTALL_DIR  where to put the binary; default: ~/.local/bin (no sudo)
#
# Downloads adlib_<os>_<arch>.tar.gz and checksums.txt from the GitHub
# release, verifies the SHA-256 and installs the binary. Asset names are
# stable, so no GitHub API call is needed.
set -eu

REPO="limaresearch/adlib"
VERSION="${ADLIB_VERSION:-latest}"
INSTALL_DIR="${ADLIB_INSTALL_DIR:-$HOME/.local/bin}"

say() { printf '%s\n' "$*" >&2; }
fail() { say "adlib install: $*"; exit 1; }

case "$(uname -s)" in
  Linux) os=linux ;;
  Darwin) os=darwin ;;
  *) fail "unsupported system $(uname -s). On Windows, run this inside WSL." ;;
esac
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  arm64 | aarch64) arch=arm64 ;;
  *) fail "unsupported architecture $(uname -m)" ;;
esac

if [ "$VERSION" = "latest" ]; then
  base="https://github.com/$REPO/releases/latest/download"
else
  base="https://github.com/$REPO/releases/download/$VERSION"
fi
asset="adlib_${os}_${arch}.tar.gz"

if command -v curl >/dev/null 2>&1; then
  fetch() { curl -fsSL -o "$2" "$1"; }
elif command -v wget >/dev/null 2>&1; then
  fetch() { wget -q -O "$2" "$1"; }
else
  fail "curl or wget is required"
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT INT TERM

say "Downloading $asset ($VERSION)…"
fetch "$base/$asset" "$tmp/$asset" || fail "could not download $base/$asset"
fetch "$base/checksums.txt" "$tmp/checksums.txt" || fail "could not download checksums.txt"

expected="$(grep " $asset\$" "$tmp/checksums.txt" | cut -d ' ' -f 1)"
[ -n "$expected" ] || fail "$asset is not listed in checksums.txt"
if command -v sha256sum >/dev/null 2>&1; then
  actual="$(sha256sum "$tmp/$asset" | cut -d ' ' -f 1)"
else
  actual="$(shasum -a 256 "$tmp/$asset" | cut -d ' ' -f 1)"
fi
[ "$expected" = "$actual" ] || fail "checksum mismatch for $asset"

tar -xzf "$tmp/$asset" -C "$tmp" adlib
mkdir -p "$INSTALL_DIR"
install -m 0755 "$tmp/adlib" "$INSTALL_DIR/adlib" 2>/dev/null || { cp "$tmp/adlib" "$INSTALL_DIR/adlib" && chmod 0755 "$INSTALL_DIR/adlib"; }

say "Installed $("$INSTALL_DIR/adlib" --version 2>/dev/null || echo adlib) to $INSTALL_DIR/adlib"
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) say "Add it to your PATH:  export PATH=\"$INSTALL_DIR:\$PATH\"" ;;
esac
command -v ffmpeg >/dev/null 2>&1 || say "adlib needs ffmpeg for the montage: brew install ffmpeg  |  sudo apt install ffmpeg"
say "Next: adlib setup   ·   Docs: https://adlib.limaresearch.com/docs"
