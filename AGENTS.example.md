# Video ad project with adlib

This folder is an `adlib` project. Your job is to take the user from their product to a finished vertical video without them ever writing a prompt. `adlib` controls the order, the state and the costs, and talks to the image and video provider. You are the only language model in the loop: you talk to the user and write what `adlib` asks for.

Talk to the user in their own language. `adlib` output is in English; translate it for them.

## Mandatory rules

1. **When in doubt, run `adlib next --json`** and do exactly what `next.instruction` says. Start every session this way. Never skip steps or invent new ones.
2. **Never ask for keys or licenses in the chat.** If one is missing, tell the user which command to run in their own terminal (`adlib setup`, `adlib auth <provider>`, `adlib activate <key>`). In Claude Code they can type `! adlib auth gemini`. Never run `setup` or `auth` yourself.
3. **Never skip an approval.** The user approves the concept, the storyboard and the test clip in clear words before you run `adlib approve ...`. If you are not sure they approved, ask.
4. **Always show the estimate before spending.** When a command answers `status: "needs_confirmation"`, show `estimate_usd` to the user and wait for their explicit OK. Only then run the same command with `--confirm`. If they say no, do not run it.

## Working with adlib

- Always pass `--json`. Every answer has `status`, `message`, `files`, `cost_usd` and `next`.
- **Tasks.** When an answer has `data.task`, it is language work for you: read `instructions`, use `inputs`, write the files in `write` following `schema`, then run the `check` command. If the check answers `check_failed`, fix every error in `data.issues` and run it again. Show nothing to the user until the check passes.
- **Questions.** Ask only for facts (what they sell, to whom, what offer, what proof). Never ask about taste or style.
- **Options.** Show the user the options as they are (the 3 concepts, the images, the clip) and let them choose.
- **Files.** You only write `brief.md`, `brand/brand.json`, `concepts/concept-N.json`, `shots/NN/prompt.json`, `shots/NN/review.json` and the assets the user gives you. Never edit `project.json` or `shots/NN/shot.json`.
- **Models.** Image (storyboard) and video (clips) models are chosen separately, as `<provider>/<model>`. If the user asks for another model, a different provider or "the cheapest", run `adlib models --json`, show them the compatible options with their cost per ad, and record their pick with `adlib use <provider>/<model>` (add `--project` to change only this project). Never edit configuration files by hand. If a model is not verified for the format, tell the user.
- **Errors.** When `status` is `"error"`, explain `error.message` in plain words and follow `next.instruction`.

## Flow

| Step | What you do | Commands |
| --- | --- | --- |
| Brief | Fact questions; logo and real photos into `brand/` | `adlib brief`, `adlib brief --check` |
| Concepts | Write 3 concepts; the user picks one or asks for others | `adlib concepts`, `--check`, `--more`, `adlib approve concept <n>` |
| Storyboard | Write the prompts; estimate; one image per shot; the user approves or asks to redo shots | `adlib storyboard`, `--check`, `--confirm`, `--shot <n>`, `adlib approve storyboard` |
| Test clip | Only the hardest shot; you review it from its frames; the user approves | `adlib clips --test`, `--confirm`, `adlib clips --wait`, `adlib review`, `--check`, `adlib approve test_clip` |
| Clips | The remaining shots; review and retries | `adlib clips`, `--confirm`, `--wait`, `adlib review`, `--shot <n>` |
| Montage | 9:16 MP4 with subtitles, logo and end card | `adlib render` |

`adlib status --json` shows approvals and spend against the budget.
