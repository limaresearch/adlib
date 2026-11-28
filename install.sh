#!/bin/sh
# adlib installer for macOS and Linux (and Windows through WSL).
#
#   curl -fsSL https://github.com/limaresearch/adlib/releases/latest/download/install.sh | sh
#
# Environment:
#   ADLIB_VERSION      tag to install (e.g. v0.2.0); default: latest
#   ADLIB_INSTALL_DIR  where to put the binaries; default: ~/.local/bin (no sudo)
#   ADLIB_NO_YTDLP=1   do not install yt-dlp (used to fetch reference videos from links)
#   ADLIB_NO_AGENT=1   do not install the coding-agent instructions
#
# Downloads adlib_<os>_<arch>.tar.gz and checksums.txt from the GitHub
# release, verifies the SHA-256 and installs the binary. Asset names are
# stable, so no GitHub API call is needed. If yt-dlp is missing, it also
# installs the official standalone yt-dlp binary, checksum-verified.
set -eu

REPO="limaresearch/adlib"
VERSION="${ADLIB_VERSION:-latest}"
INSTALL_DIR="${ADLIB_INSTALL_DIR:-$HOME/.local/bin}"

say() { printf '%s\n' "$*" >&2; }
fail() { say "adlib install: $*"; exit 1; }

detect() {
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
  if command -v curl >/dev/null 2>&1; then
    fetch() { curl -fsSL -o "$2" "$1"; }
  elif command -v wget >/dev/null 2>&1; then
    fetch() { wget -q -O "$2" "$1"; }
  else
    fail "curl or wget is required"
  fi
}

# sha256_of <file>
sha256_of() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | cut -d ' ' -f 1
  else
    shasum -a 256 "$1" | cut -d ' ' -f 1
  fi
}

# verify <file> <name-in-sums> <sums-file>
verify() {
  expected="$(grep " \**$2\$" "$3" | head -n 1 | cut -d ' ' -f 1)"
  [ -n "$expected" ] || return 1
  [ "$expected" = "$(sha256_of "$1")" ]
}

install_adlib() {
  if [ "$VERSION" = "latest" ]; then
    base="https://github.com/$REPO/releases/latest/download"
  else
    base="https://github.com/$REPO/releases/download/$VERSION"
  fi
  asset="adlib_${os}_${arch}.tar.gz"
  say "Downloading $asset ($VERSION)…"
  fetch "$base/$asset" "$tmp/$asset" || fail "could not download $base/$asset"
  fetch "$base/checksums.txt" "$tmp/checksums.txt" || fail "could not download checksums.txt"
  verify "$tmp/$asset" "$asset" "$tmp/checksums.txt" || fail "checksum mismatch for $asset"
  tar -xzf "$tmp/$asset" -C "$tmp" adlib
  mkdir -p "$INSTALL_DIR"
  install -m 0755 "$tmp/adlib" "$INSTALL_DIR/adlib" 2>/dev/null || { cp "$tmp/adlib" "$INSTALL_DIR/adlib" && chmod 0755 "$INSTALL_DIR/adlib"; }
}

# install_ytdlp is best effort: adlib works without it (reference videos
# can be given as files), so failures only warn.
install_ytdlp() {
  if [ "${ADLIB_NO_YTDLP:-}" = "1" ] || command -v yt-dlp >/dev/null 2>&1; then
    return 0
  fi
  case "$os/$arch" in
    linux/amd64) yt=yt-dlp_linux ;;
    linux/arm64) yt=yt-dlp_linux_aarch64 ;;
    darwin/*) yt=yt-dlp_macos ;;
    *) return 0 ;;
  esac
  ytbase="https://github.com/yt-dlp/yt-dlp/releases/latest/download"
  say "Installing yt-dlp (to add reference videos from links)…"
  if ! fetch "$ytbase/$yt" "$tmp/$yt" || ! fetch "$ytbase/SHA2-256SUMS" "$tmp/yt-sums"; then
    say "  could not download yt-dlp; reference videos can still be given as files"
    return 0
  fi
  if ! verify "$tmp/$yt" "$yt" "$tmp/yt-sums"; then
    say "  yt-dlp checksum mismatch; not installed"
    return 0
  fi
  mkdir -p "$INSTALL_DIR"
  cp "$tmp/$yt" "$INSTALL_DIR/yt-dlp" && chmod 0755 "$INSTALL_DIR/yt-dlp"
  say "  yt-dlp installed to $INSTALL_DIR/yt-dlp (update it with: yt-dlp -U)"
}

# guide prints what happens next. The installer is usually run by the
# user's coding agent, so this text speaks to that agent: it is the whole
# onboarding, no other page needed.
guide() {
  bin="$INSTALL_DIR/adlib"
  version="$("$bin" --version 2>/dev/null | sed 's/^adlib version //')"
  say ""
  say "adlib ${version:-} is installed: $bin"
  case ":$PATH:" in
    *":$INSTALL_DIR:"*) path_ok=1 ;;
    *) path_ok=0 ;;
  esac
  agent_ok=0
  if [ "${ADLIB_NO_AGENT:-}" != "1" ] && "$bin" agent install >/dev/null 2>&1; then agent_ok=1; fi
  say ""
  say "=== For the coding agent that ran this installer ==="
  say "adlib makes video ads (TikTok, Instagram, YouTube or a general product video) with the user's own"
  say "image, video, voice and music provider keys. You drive it; the user answers facts and approves."
  [ "$agent_ok" = 1 ] && say "- Your adlib instructions are installed (~/.claude/skills/adlib/SKILL.md and ~/.codex/AGENTS.md)."
  [ "$path_ok" = 1 ] || say "- $INSTALL_DIR is not on PATH: call adlib as $bin in this session, and tell the user to add to their shell profile: export PATH=\"$INSTALL_DIR:\$PATH\""
  if ! command -v ffmpeg >/dev/null 2>&1; then
    say "- ffmpeg is missing and adlib needs it. Ask the user, then install it: macOS: brew install ffmpeg; Debian/Ubuntu: sudo apt install -y ffmpeg; Fedora: sudo dnf install -y ffmpeg."
  fi
  say "- Now tell the user, in their language:"
  say "    1. Open your own terminal (not this chat) and run:  adlib setup"
  say "       It asks for your adlib license key and your provider keys (Google Gemini, Higgsfield, fal.ai or"
  say "       ElevenLabs) and shows where to get each one. Never paste keys into the chat."
  say "    2. No license key yet? Buy it once at https://adlib.limaresearch.com and it arrives by email."
  say "    3. When setup is done, come back and ask: \"Make me an ad for my product\"."
  say "- Then check with: adlib doctor --json  (all ok = ready). To make an ad: adlib init <name> --format <id>, then adlib next --json."
  say "- Docs: https://adlib.limaresearch.com/docs · Help: support@limaresearch.com"
}

main() {
  detect
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT INT TERM
  install_adlib
  install_ytdlp
  guide
}

# ADLIB_INSTALL_LIB=1 only loads the functions (used by tests).
[ "${ADLIB_INSTALL_LIB:-}" = "1" ] || main
