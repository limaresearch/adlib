# Installing adlib

adlib is a single binary for macOS and Linux. On Windows it runs inside WSL.

## From Claude Code or Codex

Paste this into Claude Code or Codex:

```text
Install adlib: run curl -fsSL https://github.com/limaresearch/adlib/releases/latest/download/install.sh | sh and follow what it prints.
```

The installer prints a guide for the agent: it installs adlib's instructions for Claude Code (`~/.claude/skills/adlib/SKILL.md`) and Codex (`~/.codex/AGENTS.md`), installs ffmpeg when it can (Homebrew on macOS, or the Linux package manager when no password is needed; otherwise it ends with the exact command to run), checks your PATH, and tells you to run `adlib setup` in your own terminal. Keys are typed there, never in the chat.

## macOS and Linux

```sh
curl -fsSL https://github.com/limaresearch/adlib/releases/latest/download/install.sh | sh
```

It installs to `~/.local/bin` without sudo. Set `ADLIB_INSTALL_DIR` to change that, or `ADLIB_VERSION=v0.1.0` to pin a version.

If `yt-dlp` is missing, the installer also adds the official [yt-dlp](https://github.com/yt-dlp/yt-dlp) binary (checksum-verified) so adlib can take reference ads from TikTok, YouTube or Reels links. Skip it with `ADLIB_NO_YTDLP=1`; reference videos can always be given as files. Keep it current with `yt-dlp -U`, since platforms change often.

With Homebrew (installs ffmpeg and yt-dlp too):

```sh
brew install --cask limaresearch/tap/adlib
```

Debian/Ubuntu and Fedora packages (`adlib_linux_<arch>.deb` / `.rpm`) are attached to every release.

## Windows

From PowerShell:

```powershell
irm https://github.com/limaresearch/adlib/releases/latest/download/install.ps1 | iex
```

It checks for WSL and installs adlib inside it. Run adlib and your coding agent from the WSL terminal.

## Updating

```sh
adlib update
```

It installs the latest release over the current binary (checksum-verified), shows what changed and refreshes your coding agent's instructions. With Homebrew use `brew upgrade --cask adlib`. Every command mentions a new version at most once a day; set `ADLIB_NO_UPDATE_CHECK=1` to turn that off.

## Manual download

Every release has stable asset names, so these URLs always point to the latest version:

| System | File |
| --- | --- |
| macOS Apple Silicon | `releases/latest/download/adlib_darwin_arm64.tar.gz` |
| macOS Intel | `releases/latest/download/adlib_darwin_amd64.tar.gz` |
| Linux x86-64 | `releases/latest/download/adlib_linux_amd64.tar.gz` |
| Linux ARM64 | `releases/latest/download/adlib_linux_arm64.tar.gz` |
| Checksums | `releases/latest/download/checksums.txt` |

Prefix them with `https://github.com/limaresearch/adlib/`. Verify with `sha256sum -c checksums.txt --ignore-missing`.

## After installing

```sh
adlib setup              # once per machine: license, provider keys, default models
adlib init my-ad         # then open your coding agent in my-ad/ and ask for an ad
```

adlib needs `ffmpeg` (`brew install ffmpeg` or `sudo apt install ffmpeg`). macOS may block the unsigned binary the first time; the Homebrew cask clears that flag for you.

## License and docs

adlib needs a license key to make ads (a one-time payment, updates included) from [adlib.limaresearch.com](https://adlib.limaresearch.com); activate it with `adlib activate <license-key>`. Full documentation: [adlib.limaresearch.com/docs](https://adlib.limaresearch.com/docs).

## For agents

If `adlib` is not installed, ask the user to run the install command above in their own terminal, then `adlib setup`. Never ask for keys in the chat. Inside a project, start with `adlib next --json`.
