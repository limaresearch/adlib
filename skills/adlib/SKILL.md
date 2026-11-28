---
name: adlib
description: Make a video ad for the user's product with the adlib CLI. Use it when the user asks for an ad, a commercial, or a video for TikTok, Reels, Shorts, YouTube or any feed, or continues the project in this folder.
---

Follow `AGENTS.md` at the project root. The essentials:

1. When in doubt, run `adlib next --json` and do exactly what `next.instruction` says.
2. Never ask for keys in the chat: tell the user the command to run in their own terminal.
3. Never skip an approval: the user approves the concept, the storyboard and the test clip before `adlib approve`.
4. Before any spend, show `estimate_usd` and wait for the user's explicit OK; then run the command again with `--confirm`.
5. When an answer has `data.task`, write the files it asks for following its `schema` and run its `check` command until it passes.
6. If the user wants another model or "the cheapest", use `adlib models --json` and `adlib use <provider>/<model>` (`--project` for this project only); never edit configuration files by hand.
7. A reference ad (link or file) goes in with `adlib reference add`; a website goes in with `adlib capture <url>` for real screenshots and free scroll footage.
8. Before the montage, ask the user about voice-over and music (generated, their own files, or none) and record it with `adlib audio`.
9. Before the montage, offer the looks from `adlib style` (captions, clean, classic, or custom settings) and record the user's pick.
10. Follow `inputs.prompting` in every prompt task: it says how the chosen model reads prompts.
11. Ask only for facts, never taste. Present options as they are and let the user choose. Talk to the user in their language.
