# adlib

Video ads, guided by your coding agent.

adlib is a CLI that your coding agent drives to take you from "I want an ad for my product" to a finished video ad without writing a single prompt: vertical for TikTok, Reels and Shorts, horizontal for YouTube, 4:5 for feeds. You bring facts and assets; your agent asks the questions, proposes three concepts to pick from, and adlib generates the storyboard, a test clip and the final clips with your own image and video provider key, then adds your brand on top by code.

- **No prompting.** Proven ad formats do the creative work; you choose instead of create.
- **Cheap before expensive.** Text, then stills, then one test clip, then the rest. Every paid step shows an estimate and waits for your OK.
- **Start from an ad you like.** Give it a TikTok, YouTube or Reels link (or a video file) and adlib breaks it down so your agent adapts its hook and pacing, or clones its structure shot by shot, without copying its brand, people or music.
- **Real footage of your site.** `adlib capture <url>` takes real screenshots and a smooth scroll clip of your page: exact UI, zero generation cost.
- **Voice and music.** Generated voice-over and music, your own recordings and tracks, or just the sound the video model made, mixed and leveled for social platforms.
- **Videos drawn in code.** 26 styles (from stick figures, whiteboard and comics to chat stories, kinetic type, premium 3D product shots, watercolor, pixel art and anime action) draw every shot on your machine: no generation cost, the same result every time. `adlib styles` lists them.
- **Your look.** Social captions with the hook on screen, a clean video with no text at all, or classic subtitles, with cuts or transitions.
- **Your keys, your models.** Gemini API, Higgsfield, fal.ai (Wan, Kling, Seedance, MiniMax, Nano Banana), Sand AI (MAGI-2), OpenAI (GPT Image, the images of ChatGPT), ElevenLabs, and for voice-over Inworld, Cartesia, Azure AI Speech and Speechify today; pick image, video, voice and music models separately with `adlib models` and `adlib use`.

## Install

### From Claude Code or Codex

Paste this into Claude Code or Codex:

```text
Install adlib: run curl -fsSL https://github.com/limaresearch/adlib/releases/latest/download/install.sh | sh and follow what it prints.
```

The installer explains the rest to your agent: it installs adlib, teaches Claude Code (`~/.claude/skills/adlib/`) and Codex (`~/.codex/AGENTS.md`) how to use it, and tells you the one step left: run `adlib setup` in your own terminal for your license and provider keys.

### By hand

```sh
curl -fsSL https://github.com/limaresearch/adlib/releases/latest/download/install.sh | sh
adlib setup
```

Homebrew: `brew install --cask limaresearch/tap/adlib`, then `adlib agent install`. Windows (WSL): see [install.md](install.md).

## Use

```sh
adlib init my-ad && cd my-ad
# open Claude Code or Codex here, then say: "I want an ad for my app"
```

`adlib init` puts the agent instructions in the project: an agent skill ([`skills/adlib/SKILL.md`](skills/adlib/SKILL.md)) and an [`AGENTS.md`](AGENTS.example.md).

## Docs

Full documentation: **[adlib.limaresearch.com/docs](https://adlib.limaresearch.com/docs)**.

## License and pricing

adlib needs a **license key: a one-time payment, updates included**, with no subscription and no expiry. It unlocks every format: TikTok, Instagram Reels and feed, YouTube Shorts and in-stream, and general product videos. Buy it at **[adlib.limaresearch.com](https://adlib.limaresearch.com)**, then run `adlib activate <license-key>`.

Support: [support@limaresearch.com](mailto:support@limaresearch.com).

Image and video generation is paid by you, directly to your provider, with your own key. See [LICENSE.md](LICENSE.md).

---

By [limaresearch](https://github.com/limaresearch) · made by [@azhtom](https://github.com/azhtom) / [@batd3v](https://x.com/batd3v). This repository holds the releases and documentation of adlib.
