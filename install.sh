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
#   ADLIB_NO_FFMPEG=1  do not try to install ffmpeg (Homebrew, or the Linux
#                      package manager when no password is needed)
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

# install_ffmpeg is best effort: it uses the system package manager only
# when that needs no password prompt (Homebrew on macOS, root or
# passwordless sudo on Linux). Otherwise the guide asks for it clearly.
install_ffmpeg() {
  if [ "${ADLIB_NO_FFMPEG:-}" = "1" ] || command -v ffmpeg >/dev/null 2>&1; then
    return 0
  fi
  brew_bin="$(command -v brew 2>/dev/null || true)"
  [ -n "$brew_bin" ] || for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [ -x "$b" ] && brew_bin="$b" && break
  done
  if [ -n "$brew_bin" ]; then
    say "Installing ffmpeg with Homebrew (adlib needs it to render)…"
    "$brew_bin" install ffmpeg >&2 || say "  brew install ffmpeg failed"
  elif [ "$os" = linux ]; then
    if [ "$(id -u)" = 0 ]; then
      sudo_cmd=""
    elif command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
      sudo_cmd="sudo -n"
    else
      return 0
    fi
    say "Installing ffmpeg (adlib needs it to render)…"
    if command -v apt-get >/dev/null 2>&1; then
      $sudo_cmd apt-get install -y ffmpeg >&2 || say "  apt-get install ffmpeg failed"
    elif command -v dnf >/dev/null 2>&1; then
      $sudo_cmd dnf install -y ffmpeg >&2 || say "  dnf install ffmpeg failed"
    elif command -v pacman >/dev/null 2>&1; then
      $sudo_cmd pacman -S --noconfirm ffmpeg >&2 || say "  pacman -S ffmpeg failed"
    fi
  fi
  # Homebrew may not be on PATH yet in this shell.
  for d in /opt/homebrew/bin /usr/local/bin /home/linuxbrew/.linuxbrew/bin; do
    [ -x "$d/ffmpeg" ] && PATH="$d:$PATH" && export PATH && break
  done
  return 0
}

# ffmpeg_help prints the exact steps when ffmpeg is still missing.
ffmpeg_help() {
  say ""
  say "!!! ACTION NEEDED: ffmpeg is not installed. adlib cannot render any video without it."
  say "    Ask the user, then run the command for this system (it may ask for their password):"
  if [ "$os" = darwin ]; then
    say "    macOS with Homebrew:     brew install ffmpeg"
    say "    macOS without Homebrew:  first install Homebrew from https://brew.sh :"
    say "      /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
    say "      then: brew install ffmpeg"
  else
    say "    Debian/Ubuntu:  sudo apt install -y ffmpeg"
    say "    Fedora:         sudo dnf install -y ffmpeg"
    say "    Arch:           sudo pacman -S ffmpeg"
  fi
  say "    Then check with: adlib doctor"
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
    say "- FIRST: ffmpeg is missing (see ACTION NEEDED at the end). Install it before anything else."
  fi
  say "- Now tell the user, in their language:"
  say "    1. Open your own terminal (not this chat) and run:  adlib setup"
  say "       It asks for your adlib license key and your provider keys (Google Gemini, Higgsfield, fal.ai or"
  say "       ElevenLabs) and shows where to get each one. Never paste keys into the chat."
  say "    2. No license key yet? Buy it once at https://adlib.limaresearch.com and it arrives by email."
  say "    3. When setup is done, come back and ask: \"Make me an ad for my product\"."
  say "- Then check with: adlib doctor --json  (all ok = ready). To make an ad: adlib init <name> --format <id>, then adlib next --json."
  say "- Docs: https://adlib.limaresearch.com/docs · Help: support@limaresearch.com"
  command -v ffmpeg >/dev/null 2>&1 || ffmpeg_help
}

main() {
  detect
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT INT TERM
  install_adlib
  install_ytdlp
  install_ffmpeg
  guide
}

# ADLIB_INSTALL_LIB=1 only loads the functions (used by tests).
[ "${ADLIB_INSTALL_LIB:-}" = "1" ] || main
