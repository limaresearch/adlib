# Changelog

Every adlib release, newest first. To update, run `adlib update` (Homebrew: `brew upgrade --cask adlib`).

## v0.16.0 (2026-12-08)

### MAGI-2: 1080p takes of up to 30 s, and Sand AI as a provider
- New video model: Sand AI's MAGI-2, image to video in one 1080p take of 4 to 30 s at US$0.08 a second, on Higgsfield (`higgsfield/sand/magi-2/image-to-video`) and straight from Sand AI with a new provider (`adlib auth sand`, then `adlib use sand/magi-2/image-to-video`). adlib asks for the format's aspect ratio with the sound off.

## v0.15.0 (2026-12-08)

### Happy Wan: up to 45 s in one take, and talking creators that move
- New video model: Alibaba's Happy Wan, image to video in one take of up to 45 s, on fal (`fal/alibaba/happy-wan/image-to-video`) and on Higgsfield, where Happy Wan Prime is a higher tier (`higgsfield/alibaba/happy-wan/image-to-video`, `higgsfield/alibaba/happy-wan-prime/image-to-video`). adlib asks for 720p with its sound off. `adlib models --kind video`, then `adlib use`.
- Happy Wan also makes your creators talk: `fal/alibaba/happy-wan/reference-to-video` takes one still and the voice of the line and makes a talking clip of up to 45 s, where the hands, body and setting move too, not only the mouth. US$0.10 a second at 720p. `adlib use fal/alibaba/happy-wan/reference-to-video`, then `adlib cast talk`.

## v0.14.0 (2026-12-06)

### Your creators talk with a real voice: adlib cast talk
- `adlib cast talk <name>` makes a talking head of a persona or any character of your cast: up to 40 words, read by your voice model (ElevenLabs or any other) and lip synced with a lipsync model. Podcast hosts, testimonials, explainers to the camera.
- Add a `line` to `adlib cast react` and the reaction says it, up to 15 words, in the same voice.
- Each character keeps its voice: the same person always sounds the same, in every reaction, talk and project.
- New model kind, lipsync: LatentSync, Sync Lipsync 2.0, VEED Lipsync and Kling Lipsync on fal, plus talking heads from one photo (Kling AI Avatar, OmniHuman 1.5, VEED Fabric). Free: LatentSync on a public Hugging Face Space. `adlib models --kind lipsync`, then `adlib use`.
- Estimate first, `--voice-only` to hear the voice for a few cents, `--still-only` to approve the frame.
- A new talking base is made as long as the line, so it does not repeat. A talk on a shorter existing clip warns you before spending: that clip plays forward, then backward.

### Your product in their hands
- `adlib cast react` can put your own product, an outfit or any prop in the character's hands: list it in `"with": ["my-serum"]` in the reaction file and the still uses your product photo as a reference. A new product photo makes a new still.
- It works with a spoken line too, and in the new base of `adlib cast talk`: a host holding your product while they talk.

### Better prompts for products in hand and talking shots
- The tasks of `adlib cast react` and `adlib cast talk` now ask for the product's size against the hand, sides named from the frame and a hand count in close-ups, so the product is not drawn too big and no third hand shows up.
- With two people in the frame, only the speaker's mouth follows the voice.
- New prompting rules in the craft guides (`adlib docs craft-video-prompting`, `adlib docs craft-ugc`): no ages in prompts, a new reference for a new state, and how to switch off what a reference shows.

## v0.13.0 (2026-12-05)

### Free UGC personas, and new reactions of the same face
- `adlib cast get` lists free UGC creator personas: fictional, AI-generated people, free for commercial use, each with a character sheet and short reaction clips (shock, laugh, disgust, confused, omg, skeptical, excited, tired). `adlib cast get <name>` installs one, `adlib cast use <name>` puts its clips in your project, ready for any shot, for free.
- `adlib cast react <name>` makes a new reaction of a persona or any character of your cast in one command: the same face, a new emotion or setting, with your own image and video models. Estimate first, `--still-only` to approve the still cheaply, and the clip lands in `brand/footage/`.

### OpenAI images
- New image provider: OpenAI's GPT Image models, the images of ChatGPT, with your own OpenAI API key (`adlib auth openai`). High quality for photoreal creators and cast sheets (about US$0.05 an image), medium for cheaper drafts (about US$0.04).
- Your cast and your own photos go along as references, up to 16 per image.

### Reaction hook format
- New `reaction-hook` format (9:16): a 1 to 2 second reaction of a persona under a big hook line, then your product demo, a short payoff and the offer.

### Better free video: Wan 2.2 14B
- Free mode and `adlib doctor` now pick Wan 2.2 14B on a public Hugging Face Space for free image-to-video clips (2 to 5 seconds, 9:16 or 16:9), using your own free Hugging Face quota.
- Prompting tips for open models (Wan, LTX) in `adlib docs craft-video-prompting`.

### Fixes
- Commands running in parallel on one project no longer lose each other's spend: `adlib status` and the budget checks count every charge, cast sheets, stills and clips included.
- Each command's `cost_usd` is its own cost, not what other commands spent at the same time.
- Reaction stills: the guidance asks for one single moment (no collage or grid) and a propped-up phone for two-handed actions (no third hand). A still in another ratio is cropped to 9:16 before the clip.

## v0.12.0 (2026-12-03)

### Bigger kits: animals, vehicles and everyday things
- The character styles (animated feature 3D, 3D explainer, claymation, blocky 3D, pop-up paper, paper cutout, hand-painted anime, watercolor, stick figures, whiteboard, pencil test, comic book, comic-shaded 3D, anime action, pixel art, isometric, flat explainer and collage) now draw many more things in their own look: animals that walk, fly or swim (dogs of several breeds, cats, birds, horses, cows, sheep, pigs, fish and more), vehicles that move (cars, buses, bikes, scooters, trucks, trains, planes, boats), dozens of everyday objects (phones, laptops, food, gifts, umbrellas, trophies, furniture, plants) and more kinds of people (chefs, doctors, workers, athletes, kids to elders).
- `adlib styles <id>` lists everything a style can draw.

### Draw what the style does not have
- A style scene can now hold custom actors: anything the style's kit lacks (a dragon, a specific machine, a mascot) drawn by a small JS file in the project, `{"kind": "custom", "file": "motion/dragon.js"}`, and keyed like any actor (moves, poses, gestures, facing, fades, camera depth).
- In three.js styles a custom actor is a real 3D object that joins the set's scene, with its lights, shadows and lens; it can ride water or hills under it.
- The checks treat it like a kit actor: its box and head are measured for overlaps and off-screen problems, and a file that is missing, does not compile (with its line), has no draw function or fails while drawing is named with the field to fix.
- `adlib docs styles` has a new section, When the kit does not have it, with a complete 2D dragon and a 3D boat to start from.

### Hybrid videos: generated and code-drawn shots in one video
- Any shot of a generated format (short-story, tiktok-launch, the product ads) can now be drawn by code in one of adlib's styles: `adlib plan --shot 3 --method style --style product3d`. It is how agencies mix CGI packshots with live action: your exact product with its real label, the price, the logo and the end card, next to generated people and places.
- A style shot costs US$0 and never calls a provider. The plan says why it is drawn by code, and every estimate and `--confirm` total counts only the generated shots.
- Your agent gets the style's vocabulary and the video's frame for that shot, and the storyboard check makes sure the scene is in the planned style and fits the frame.
- Free means free: in a free project (`adlib free on`, `--free` or `--budget 0`) no shot is generated. Every shot is drawn by code or is your own footage, and the plan points to a style format (e.g. feature3d-story) or to style shots.

## v0.11.0 (2026-12-03)

### 3- and 6-month licenses
- Besides the lifetime license, adlib now works with 3-month and 6-month licenses: one payment each, everything included, nothing renews or charges again.
- `adlib license` shows which one you have. When a 3- or 6-month license ends, adlib says so clearly, stops making videos and keeps your projects and files; buy a new one or move to the lifetime license, then `adlib activate <new-key>`.

### Cast: the same characters and places in every shot
- `adlib cast add <name> --kind character|location|prop|style` records a recurring character, place, product or look, from your own photos or from a description your agent writes.
- `adlib cast sheet <name>` makes its reference sheet (a character's turnaround and expressions, a place's establishing and detail views, a product's angles), with an estimate first.
- Shots list the cast they show, and adlib sends each member's sheet, photos and description with every image request (and with video models that take reference images), within each model's limit.
- The storyboard check catches a cast member a prompt names but does not list, unknown names and members without an image.
- Your cast is kept for later projects of the same brand: `adlib cast use <name>` brings it in for free. Sheets are library images, so the same sheet is never paid twice.

### Previs: plan a shot in 3D before paying for it
- `adlib previs` draws a grey-box blocking frame of a generated shot on your machine, for free: mannequins at real heights in their poses, props at real sizes, the set and a real camera (lens in mm, height, shot size, over-the-shoulder). It also draws a depth map, an outline pass, a labeled board and a floor plan with the camera's field of view.
- Name it in a shot's prompt (`"previs": "motion/03.previs.json"`) and `adlib storyboard` sends it to the image model as a guide: as a depth or outline control on models that take one (two new fal models), or as a reference image with an instruction to keep the composition. Composition, camera and poses come out as planned, so fewer paid takes are thrown away.
- Shared layout files keep the same room and blocking across shots, and adlib warns when a cut crosses the 180-degree line. Read `adlib docs previs`.

### Any style in any shape
- Every code-drawn style can now be made in 9:16, 16:9, 4:5 or 1:1, drawn natively at that size, never cropped: a feature3d story for YouTube is `adlib init my-story --format feature3d-story --aspect 16:9`.
- `adlib aspect 16:9` changes the frame of a project later, for free: the scenes are checked again for the new frame and every shot is drawn again. Captions follow the frame.
- `adlib formats` and `adlib styles` list the frames each style format can be made in, and batches can set one `aspect` for every video.
- The style guides now ask for motion in every shot (characters that walk and act, a camera that always moves, overlapping actions), so style videos stop feeling like slides.

## v0.10.0 (2026-12-03)

### 18 more styles drawn in code
Every one draws the whole video on your machine, with no image or video model and no generation cost, like the first eight.

**For social and marketing**
- **Chat story** (`chatstory-texts`): a text conversation that plays out on screen, with typing dots, read ticks, reactions, replies and notification banners.
- **Kinetic typography** (`kinetic-short`, `kinetic-wide`): words that slam, scale and stack in time with the voice, with color fields, counters and people grids, and no dead frames.
- **Collage** (`collage-recap`): torn paper, polaroids, tape, stickers, ransom-note letters and stamps, landing with a stop-motion feel.
- **Flat explainer** (`flatcorp-explainer`, `flatcorp-explainer-wide`): clean flat characters and animated app screens and dashboards, in your brand colors.
- **Premium 3D product** (`product3d-commercial`): your product as a can, bottle, jar, tube, box or phone with your label, in glass, metal and plastic, with condensation, floating ingredients, light sweeps and callouts.
- **Claymation** (`claymation-ad`): 3D clay with fingerprints, tool marks and stop-motion boil, in miniature sets.

**For stories and channels**
- **Animated feature 3D** (`feature3d-story`): warm stylized 3D characters with expressive eyes, rim light, depth of field and squash and stretch.
- **Hand-painted anime** (`handpainted-story`): painted skies with towering clouds, wind in the grass and simple cel-shaded characters.
- **Watercolor** (`watercolor-story`): scenes that paint themselves, with pigment that blooms and dries at the edges.
- **Ink wash** (`inkwash-film`): brush strokes, misty mountains, a traveler and a seal stamp.
- **Pop-up paper** (`popup-story`): a 3D pop-up book whose paper towns unfold layer by layer.
- **Pencil test** (`pencil-test`): rough blue sketch to clean line, with boiling lines and frame numbers.
- **Lo-fi loop** (`lofi-loop`): cozy rainy rooms that loop without a seam, for long study and relax videos.

**For gaming, music and news**
- **Pixel art** (`pixelart-story`): a 16-bit world with sprites, tiles, dialogue boxes, a HUD and chiptune sounds.
- **Anime action** (`anime-hype`): speed lines, smears, impact frames, eye close-ups and a title slam.
- **Comic-shaded 3D** (`halftone3d-action`): real 3D with halftone, ink lines and print misregistration, animated on twos.
- **Neon 80s** (`synthwave-promo`): a glowing grid, a sliced sun, chrome and neon titles and VHS glitches.
- **3D globe** (`globe-explainer`): a night Earth with routes, pins, data spikes and labels anchored to places.

## v0.9.0 (2026-12-02)

### Styles: whole videos drawn in code
- Eight new styles draw every shot by code on your machine, frame by frame: no image or video model, no generation cost, the same result on every render.
  - **Stick figures** (`stickman-explainer`, `stickman-short`): hand-drawn stick people that walk, run, jump, shrug and celebrate, with marker labels and comic timing.
  - **Whiteboard** (`whiteboard-explainer`): black marker line art that draws itself, a hand that follows the tip, doodle icons, scribbles, charts and an eraser between ideas.
  - **Paper cutout** (`cutout-story`): layered paper puppets that breathe, blink and talk, in parallax sets (office, street, cafe, skyline, sunset silhouettes) with bouncy name tags, stamps and counters.
  - **Comic book** (`comic-story`): panels that open one by one, halftone shading, speech balloons, caption boxes, sound-effect lettering and page turns.
  - **Isometric** (`isometric-explainer`): clean isometric worlds of buildings, devices, trucks and little people that build up block by block, with flows, data cards and counting numbers.
  - **Documentary** (`documentary-short`, `documentary-film`): your photos or painted scenes with slow pans and 2.5D parallax, title and chapter cards, lower thirds, maps with routes, timelines, newspaper clippings, grain, letterbox and color grades.
  - **Blocky 3D** (`blocky-story`): an original blocky 3D world in real 3D, with cube-headed characters, quests, coins, achievements and follow cameras.
  - **3D explainer** (`explainer3d-whatif`): punchy "what if" shorts with stylized 3D people, props and sets, dolly and orbit moves, depth of field, impacts and big numbers.
- Each shot is a scene your agent writes as JSON: a set, characters with poses, gestures and expressions, props, overlays, camera moves and transitions. Shots can follow the voice, starting and ending on a word or a sentence, with captions from the voice.
- `adlib storyboard --check` measures every scene in the browser and catches text that does not fit, overlays covering each other or a face, things off screen and names the style does not have.
- Sound effects come from the events of the scene (a stamp lands, a marker draws, a page turns), synthesized locally, with an ambience bed if you want one.
- `adlib styles` lists the styles and their formats, `adlib styles <id>` shows a style's vocabulary, and `adlib styles <id> --scene <file> --video` previews a scene. Each style has its craft guide (`adlib docs craft-style-<id>`).
- 3D styles use your GPU when there is one and fall back to software rendering when there is not.

### Install
- The installer now installs ffmpeg when it can (Homebrew on macOS, or the Linux package manager when it needs no password). When it cannot, it ends with an ACTION NEEDED block and the exact command to run.

## v0.8.1 (2026-12-01)

### Your library: reuse what you already paid for
- Every image, clip, voice line, music bed and sound effect adlib generates is kept in your library, with its prompt, model, length, brand, project and cost.
- Before paying for an asset, adlib looks there first. The same asset made earlier (same model, prompt, size and length) is reused for free, and the estimate and `adlib status` show what it saved.
- Similar ones are listed for your agent to judge: when one fits, `adlib library use <id> --for shot:3` (or `sfx:<id>`, `music`) puts it in the project at no cost.
- Images and clips show your product or a person, so they are reused on their own only within the same brand. Music, sound effects and voice lines are reused in any project.
- Reuse is on by default. Say you want new ones and your agent adds `--fresh`, or turns it off with `adlib library off` (this project) or `adlib library off --global` (every project).
- `adlib library` lists what you have (`--kind`, `--search`), `adlib library show <id>` gives the details and the file, `adlib library remove <id>` deletes one.

### Storytelling craft
- New craft skill `adlib-storytelling` (`adlib docs craft-storytelling`): put the brand inside a format viewers already know and break one prediction, hold a question to the end, write in pictures about the viewer's life, pay off every detail and make the video worth sending. The copywriter reads it for every concepts task.

## v0.8.0 (2026-12-01)

### Highlights from a long video
- Turn a podcast, webinar, stream, interview or tutorial into short vertical clips for TikTok, Reels and Shorts: `adlib highlights <file-or-link>`. Your agent picks the best moments from the transcript; adlib cuts them locally, for free.
- The transcript comes from the video's own captions or a subtitle file you give, then a Whisper you already have installed, and only then, if you want, ElevenLabs speech-to-text (about US$0.20 per hour of audio, shown before anything is spent).
- Every clip starts and ends on a whole sentence, hooks in its first seconds and stands alone; `adlib highlights --check` catches cut sentences, overlaps and wrong lengths.
- Clips come out 9:16 (or 4:5 and 1:1), center-cropped or with the whole picture over a blurred fill, with word-by-word captions from the transcript, a title on screen for the first seconds, your logo if you want and loudness ready for the platforms, plus a frame of each and `highlights.csv`.
- Highlights is part of your adlib license, like every format.

## v0.7.0 (2026-12-01)

### Batches: many videos from one request
- Ask for "10 UGC videos of my serum", "ads for my 10 products", "20 recipe videos from this CSV" or "this campaign in 5 languages": your agent writes one `batch.json` (shared defaults, one item per video, up to 50) and `adlib batch --check` validates it.
- `adlib batch --init` creates one project per video with your shared brand (logo, photos, fonts, colors) and each item's facts already in its brief. Running it again skips the projects that exist.
- One OK for the whole batch on autopilot: `adlib batch --approve` shows the cost of every video and the total, then every video runs with its own cap.
- `adlib batch next` gives the next unfinished video and the progress, `adlib next` in the batch folder does the same, and `adlib batch status` shows each video's step, spend and final file and writes `batch.csv` for your ad manager.
- Many videos of one product get a different take each: another creator, angle or hook, so every video tests something.
- A video that waits for you (its cap reached, or a decision) does not hold up the batch: the others go on, and the batch tells you which ones wait and why.
- `adlib make --batch` runs your coding agent on several videos at once (`--parallel 2` by default, up to 4).

## v0.6.6 (2026-12-01)

- `adlib next` outside a project is no longer an error: it tells your agent how to start (ask what to make, pick a format, `adlib init`) and lists the adlib projects in the folders below, so `adlib start` in an empty folder begins cleanly.

## v0.6.5 (2026-12-01)

### Free generated shots are live
- Free mode can now generate images and short clips with a free Hugging Face token: images with Z-Image Turbo (Alibaba Tongyi) and clips of up to 5 seconds with Wan 2.2 (Alibaba) at 480p, both open models under Apache-2.0, running on adlib's preview Spaces with your own daily ZeroGPU quota. Set it up once with `adlib auth huggingface-space` (see `adlib docs free`).
- A free account covers about one or two clips a day (images cost much less); Hugging Face PRO gives 40 minutes a day. When the quota runs out, adlib keeps going with motion graphics and your footage.
- Clearer error when a free clip runs out of GPU time: make the shot 4 seconds or less, or switch it to programmed.

## v0.6.4 (2026-12-01)

### Craft skills for your agent
- Seven craft guides your agent reads before the creative work: hooks and ad scripts, UGC, prompting video models (Veo, Kling, Seedance, Runway and more), storyboards, edit rhythm for short-form, motion design (type and color) and sound. Any agent reads them with `adlib docs craft-hooks` (and the others); Claude Code gets them as skills (`adlib-hooks`, `adlib-ugc`…), installed with the installer, `adlib agent install` or the first `adlib start`.
- adlib's subagents in Claude Code use them: the copywriter reads hooks and UGC, the prompt writer reads prompting and storyboards, the reviewer checks edit rhythm (the mute test, framing, safe areas) and the motion designer reads motion design.
- Written by limaresearch from the best public sources (fal, HeyGen HyperFrames, Motion-Creative, Anthropic, ElevenLabs and the model makers' prompting guides), summarized in our own words; see docs/ATTRIBUTION.md.

## v0.6.3 (2026-12-01)

### More agents, and a team inside Claude Code
- `adlib start` opens any of these coding agents ready to direct a video: Claude Code, Codex, Grok Build, Qwen Code, Gemini CLI, Hermes, OpenCode, Amp and Cursor (`--agent <name>`; by default the first one installed). Grok Build and Qwen Code get adlib's instructions as a system prompt; the others in the first message, and they read the project's AGENTS.md.
- With Claude Code, adlib brings a team of subagents: a copywriter for concepts, a prompt writer, a reviewer that checks every clip with fresh eyes (never the one who made it) and a motion designer for custom scenes. Only adlib's own commands are pre-approved, so it stops asking permission for each step; spending still needs your OK.
- `adlib make` also runs Grok Build and Qwen Code.
- adlib never turns on an agent's skip-permissions mode.

## v0.6.2 (2026-12-01)

### Start from your terminal
- `adlib start "a TikTok ad for https://myapp.com"` opens Claude Code (or Codex) in the folder with adlib's director instructions added to its system prompt and your request as the first message.
- `adlib make "a TikTok ad for https://myapp.com"` runs Claude Code for you without its chat window: each adlib step is shown as it happens, the agent's questions appear in your terminal and your answers go back to it. `--cap 10` means you accept autopilot up to US$10. adlib still never calls a language model itself: it launches the agent you already have, signed in with your account.

## v0.6.1 (2026-12-01)

### More image and video models
- New video models on keys you may already have: Veo 3.1 Fast, Kling 4.0, Wan 3.0 and PixVerse v6 on fal; Seedance 2.5 and Wan 3.0 on Higgsfield. Prices are from each provider's model page, audio off.
- New provider: Runway (`adlib auth runway`). Gen-4.5, Veo 3.1 Fast and Kling 4.0 for clips, Gen-4 Image for stills with up to 3 references. One prepaid key; `adlib doctor --online` shows the credit balance.
- New provider: MiniMax (`adlib auth minimax`), straight from the maker of Hailuo: MiniMax H3 and H3 Lite clips of 4 to 15 seconds, silent, framed by the start image.
- New provider: Black Forest Labs (`adlib auth bfl`): FLUX 3 Image and FLUX 3 Image Klein stills with up to 10 reference images in every aspect ratio, 4:5 included. Failed and blocked images are not charged; `adlib doctor --online` shows the credit balance.

### Voice-over in any language and accent
- The voice-over language is chosen apart from the brief: `adlib voice --lang es-PE` gives an English ad a Peruvian Spanish voice (also `es-MX`, `es-AR`, `es-ES`, `en-GB`, `pt-BR`...), and `--accent` names an accent the locale does not (rioplatense). It is kept in the project; `--lang auto` follows the brief again.
- Voices are listed for that language and accent first: the ElevenLabs shared Voice Library is searched by locale and accent (a library voice is added to your account the first time it is used), and Gemini's Extended Voice Library by language and region. The locale is sent to the models that take one (ElevenLabs v3 and later, Inworld, Cartesia, Speechify).
- When the voice speaks another language than the on-screen text, adlib says so, and the voice task asks for the lines translated from the approved script.

### New voice providers
- Inworld (TTS-2 and TTS-2 Flash): the locale sets the accent of any voice, with 21 Spanish varieties, from US$0.015 per 1,000 characters.
- Cartesia (Sonic 3.6), Azure AI Speech (neural voices, 22 Spanish locales; the credential is `<region>:<key>`) and Speechify (Simba 3.5).
- MiniMax Speech 2.8 HD through fal, with your fal key.
- Each is registered with `adlib auth <provider>` and checked at no cost.

### Voice lines that run long
- A voice line longer than its shot is sped up a little (at most x1.2) and, if still longer, now cut with a short fade at the end of the shot instead of running over the next line. `adlib voice --confirm` and `adlib render` say what happened to each line (shot, line and shot length, speed-up, seconds cut).

## v0.6.0 (2026-12-01)

### Longer generated shots
- A generated shot can now be longer than what the video model makes in one clip: adlib makes it as several clips in a row, each starting on the last frame of the one before, and joins them. A 30-second shot on a model that makes 10 seconds is three clips. The plan, the estimate and the ledger count every clip, and a chain that stops (a failed job or the budget cap) continues from the next clip without paying again for the ones already made.

### Long videos
- Videos can now last up to 30 minutes (before: 3). `adlib init <name> --seconds 600` makes a 10-minute story or spot: every beat becomes as many shots as it needs, each with its own prompt, and the whole cost is quoted before anything is spent.
- A busy provider no longer stops a long run: adlib sends a few jobs at a time, waits as long as the provider asks when it answers "too many requests" (Retry-After, or Gemini's retry delay), and sends the same job again. Refused submissions are never charged; jobs that could not be sent are listed for the next run.
- A music track shorter than the video loops under it, so any music model works for long videos.

### Content, not only ads
- Three formats for fitness and training content, built on the trainer's own recording: `exercise-howto` (one exercise with its form cues and the common mistake, 9:16, 30 s), `workout-routine` (four exercises with rest timers, 9:16, 60 s) and `guided-session` (a follow-along class of up to three minutes, 16:9, with nothing written on screen).
- A new motion template, `timer`: a ring counting down with the exercise, its sets and reps, and what comes next.
- Formats can bring their own finish: `guided-session` uses `clean` (no captions, no hook, no end card, no logo) unless you choose another with `adlib style`.

## v0.5.3 (2026-12-01)

- Fixed: the final render failed ("No such file or directory") for formats that do not ask for a logo when the project had none, such as `short-story`.

## v0.5.2 (2026-11-29)

### Fixes from a QA run
- Website captures take the page one screen at a time: the fixed header stays at the top instead of covering the headline, full-height sections keep their size, and the page no longer ends in a black band. The answer now says what took the screenshots (`backend`) and warns when it had to fall back to plain screenshots.
- `adlib init --budget 0` makes a free project instead of a US$25 cap, `adlib init --free` does the same with a cap, and `adlib budget --set 0` is accepted (it blocks every spend).
- Budget errors show enough decimals that the two amounts never read the same ("US$0.0101 exceeds US$0.0100").
- Motion graphics: an html scene that paints its own background keeps it under any style pack; a brand background color in `brand.json` wins over the pack's dark and light backgrounds; a dark logo goes on a light frame (or a light plate) instead of a dark one.
- `adlib plan` says why no shot is generated (for example, the free Space is down) instead of quietly using other methods; `adlib doctor --online` checks that the free Space answers, not only the token.
- Gemini image and video models are marked "needs a paid plan" in `adlib models`, `adlib use` and `adlib doctor`, before any spend fails.
- Autopilot picks the `clean` finish when every shot is programmed, and stills or clips made locally are no longer called "real footage".

## v0.5.1 (2026-11-29)

- `adlib variants --render` only makes the files whose texts, voice, size or clips changed; running it again with nothing changed takes about a second instead of rendering every file.

## v0.5.0 (2026-11-28)

### A/B variants
- `adlib variants`: from a finished ad, your agent writes up to 10 variants for paid tests, each changing one thing: a new hook (on-screen text and, optionally, the first spoken line) or a new end card (offer and call to action). adlib checks that every variant really changes one thing and stays within the brief.
- Other sizes of every variant and of the original: 4:5, 1:1, 9:16 or 16:9, as center crops with text scaled to the new frame (a crop that would lose most of the picture is refused).
- Rendering is free. Only a new first line read by a generated voice costs money (a few cents, asked first); your own recording is never replaced.
- Files land in `out/variants/`, with a hook frame and an end frame of each to check, and `variants.csv` (file, variant, what it tests, size, texts, hypothesis) for your ad manager.

### Formats
- Four new formats for paid social: `problem-solution` (problem, agitate, solve), `old-vs-new` (the old way against the product, never naming another brand), `three-reasons` (a listicle) and `day-in-the-life`.
- Every format now says what it is for (`goal`), where it runs (`platforms`) and what it fits best (`best_for`). `adlib formats --goal conversion --platform tiktok` picks by intent.

### Free mode for one project
- `adlib free on` makes one project at no provider cost even when provider keys are registered; `adlib free off` undoes it. Before, free mode only started with no keys or from `adlib setup`, and a paid default model could still be picked.

### Fixes
- Website captures scroll through the page before the screenshot, so sections that appear on scroll are no longer blank, and cookie banners are closed or hidden.
- Website captures ask for the ad's language (from the brief, or `--lang es`), for sites that follow the browser's language.
- Editing a programmed shot's scene file (`motion/NN.html` or a layer scene) makes the shot be made again; before, the old clip stayed in the ad.

## v0.4.1 (2026-11-28)

- `adlib length --shot <n> <seconds>`: change the length of one shot at any time, for example a longer close, without changing the rest of the ad. A clip that already covers it is only cut again; programmed and footage shots are rendered again for free; a generated clip that is too short needs a new one, and adlib asks before paying for it.
- Free mode: generated shots are offered only while the free Hugging Face Space answers, so free mode works the same before the Space is deployed.

## v0.4.0 (2026-11-28)

### Free mode
- With an active license and no provider keys, adlib makes a complete video: programmed shots (motion graphics, layer scenes, real screens) and your own footage (site captures, screen recordings, product photos). Nothing is spent.
- With a free Hugging Face token (`adlib auth huggingface-space`), free mode also makes generated shots in preview quality, through a Hugging Face Space on ZeroGPU, within your account's daily GPU quota. `adlib doctor --online` shows the quota left.
- `adlib setup` now offers two ways to start: free, with no keys, or connecting your provider.
- In free mode `adlib plan` prefers your footage and programmed shots, and offers generated shots only with a token and quota left, marked as preview quality.
- When the free quota runs out on autopilot, adlib never switches to a paid provider: shots that can be programmed become programmed, otherwise the agent stops and tells you.
- New format `launch-video`: a 19-second launch video from your website and screen recordings, complete in free mode.
- `adlib docs free` explains it all.

### Fixes
- Higgsfield: Seedance and Kling no longer generate audio that adlib then discards (they did by default, and it was paid). Seedance asks for 720p explicitly.
- Higgsfield: estimates now come from the provider for Seedance and Kling. They answer with a rate card in text, which adlib now reads, and the estimate carries the start image the API requires. The catalog has the real rates as a fallback (Seedance 720p US$0.1735/s, Kling 3.0 Standard US$0.0714/s, Kling 3.0 Pro US$0.0962/s, Kling 2.6 Pro US$0.0666/s, Hailuo 2.3 about US$0.047/s); before, Seedance was estimated at less than half of what it costs.
- The run log and each answer show the net cost of a command: a failed attempt the provider refunds costs nothing.
- Your "no voice" wins over a format that expects a voice-over (with a notice).
- Editing your own clip in `brand/footage/` makes its shot be cut again.

## v0.3.0 (2026-11-28)

### Layer scenes for product ads
- New motion template `layers`: a product scene built from layers with keyframes on a design plane 1080 units wide. The cut-out product and its parts, screenshots in a phone or browser, text, shapes and drawn lines, each moving with a stated purpose. Exact, free and fully directed.
- Scenes are checked before rendering: missing files, text too small to read, layers never on screen and more than 2.5 s with nothing moving are refused.
- `adlib plan` offers layer scenes for product heroes, close-ups, app screens, feature lists and scenes.
- Keys can name a sound of the library; the sound effects task uses them, so effects land on the motion.
- `adlib cutout` records where each cut-out came from in `brand/assets/provenance.json`.

### Preview, cache and timing
- `adlib preview`: the first programmed shots at half size with a contact sheet, for free. `adlib approve preview` keeps the user's OK while those shots do not change.
- Motion renders are cached per shot and redone only when the scene, its files, the brand look or the engine change.
- The montage warns when a shot's voice line is longer than the shot: pictures fit the speech, the voice is never sped up.

## v0.2.0 (2026-11-28)

### For coding agents
- `adlib docs [topic]`: the manual is built into adlib (flow, creative, plan, autopilot, errors, output, models, tools, commands), generated from the same source as each command's help.
- `adlib commands --json`: every command with its flags, types and defaults, whether it spends money or needs confirmation, the exit codes and the JSON schema of the output.
- Every error has a stable code and says whether the agent can fix it, the exact command that fixes it (`recover`) and the command to resume. Exit codes say what to do: 0 ok, 1 fix and retry, 2 wrong command, 3 a spend waits for an OK, 4 the user must act, 5 the cap is reached, 6 the provider has no credit.
- `next.await` tells the agent when to stop and ask the user, and when the ad is done. Every answer carries `schema_version`.
- `adlib log`: every step of a project with its result, cost and, with `--why`, the reason for each decision.
- The skill and AGENTS.md are short: `adlib next` and `adlib docs` are the reference.

### Autopilot you can trust
- The autopilot policy is enforced by adlib, not only written down: within the accepted cap the agent picks and retries; it can never switch to a more expensive model, pay for attempts beyond the retry limit, raise the cap without your confirmation or install software.

### Production plan
- Every shot of every format now has a type (product close-up, kinetic text, app UI, person to camera...). A routing table says how each type is best made (generated, programmed by code or your own footage), the alternatives and why.
- `adlib plan` shows, per shot, the method, the model or tool, the reason, the cost and what is missing, and fits the plan to your budget. You approve it (`adlib approve plan`) and can change any shot (`adlib plan --shot <n> --method <method>`).
- Every model in the catalog says when to use it and when not to.

### Tools
- Tool sheets: the built-in motion graphics engine and the Real-ESRGAN upscaler, plus any engine or postprocess tool you describe in `~/.config/adlib/tools/` without updating adlib.
- `adlib engine --shot <n>` makes a shot with an external engine and checks its output; `adlib post --tool <id>` improves finished clips and keeps the originals; `adlib tools install <id>` shows what installing would mean and never installs anything.

## v0.1.2 (2026-11-28)

### Providers and models
- New provider: fal.ai. Add your key with `adlib auth fal`; `adlib doctor` shows your fal balance when the key can read billing.
- New video models on fal: Wan 3.0 Prime, Kling 3.0 Pro, Seedance 2.0 Fast and MiniMax H3. New image model: Nano Banana 2 (it switches to its edit endpoint when reference images are attached).
- Add any model of a supported provider yourself in `~/.config/adlib/models.json`, without updating adlib: `inputs` maps the model's field names, `duration_as` how it takes the length, `edit_endpoint` its reference-image variant. See the models docs.

### Creative
- Hook library: concepts and ideas now get 8 hook types (open loop, trusted messenger, call-out, switch, regret, real number, happy accident, trend format) with patterns and rules. Each concept uses a different one, filled with the brief's facts.

## v0.1.1 (2026-11-28)

### Fixes
- Autopilot: when the spending cap is below the estimate, the agent now warns the user that the ad would stop unfinished and offers to raise the cap, shorten the ad or pick cheaper models.
- Higgsfield: when the account runs out of credit, adlib says so, records no charge and tells the agent to stop and ask the user to top up instead of retrying.
- Catalog: the Higgsfield Marketing Studio image price is now US$0.25 per image, as the provider quotes it, so offline estimates match.
- License: a key from a test purchase is no longer reported as "revoked or refunded"; adlib explains it does not work with this version and how to activate a real key.

## v0.1.0 (2026-11-28)

### Formats
- Formats for every platform: `tiktok-launch` (TikTok, 9:16), `reels-ad` (Instagram Reels, 9:16), `instagram-feed` (Instagram and Facebook feed, 4:5), `youtube-shorts` (9:16), `youtube-ad` (YouTube in-stream, 16:9) and `promo-video` (general product video, 16:9).
- Your coding agent picks the format by where the ad will run.
- `ugc-video`: an AI creator talks to camera with their own lip-synced voice (needs a video model with native audio), with honest-claim rules and the AI label reminder.
- `stopmotion-ad`: tabletop stop-motion; the montage holds frames at 12 fps for real stop-motion motion.
- `short-story`: a narrated, illustrated story with no product needed; paste the story and pick an art style.
- Art styles for any format with `adlib art`: photoreal, cinematic, 3D animation, anime, storybook, watercolor, oil painting, comic, pencil sketch, flat motion graphics, pixel art, woodblock, retro VHS, product stop-motion, claymation, paper cut-out and felt.
- Any length from 5 seconds to 3 minutes: `adlib init <name> --seconds 120` or `adlib length 120`. Long ads are split into more clips and joined in the montage.

### Making ads
- Two ways to work. Assist: you pick the concept, approve the storyboard and the test clip, OK every spend, and can ask for 2 to 4 images per shot to choose from (`adlib storyboard --variants 2`, `--pick`). Autopilot (`adlib mode auto`): one OK for the total cost, then your agent picks, generates, reviews, retries failed shots and finishes the ad, never spending over the cap.
- Clip reviews use one contact sheet per shot (the still and 3 frames side by side).
- Reference ads: give a TikTok, YouTube or Reels link or a file, and adlib adapts its hook and pacing or clones its structure shot by shot.
- `adlib capture <url>` reads the product's website (name, description, texts, prices, `llms.txt`, social links, structured data, logo, colors and Google Font) so your agent drafts the brief from it, and takes real screenshots and scroll footage used as product references and as free shots.
- `adlib font "<family>"`: any Google Font for captions and on-screen text.
- Voice-over and music: generated, your own recordings and tracks, or the video model's own sound.
- Looks: social captions, a clean video with no text, or classic subtitles, with cuts or transitions.
- Every model comes with its prompting guide, so your agent writes prompts the way each model expects.

### Sound effects
- `adlib sfx`: your agent places sound effects on the timeline: whooshes on cuts, pops as words and items appear, typing on prompt bars, ticks on counters, a hit on the reveal, a ding on the offer. A free built-in library of 10 effects; custom effects (a can opening, a car door) are generated with ElevenLabs Sound Effects using your key, with an estimate first.

### Budget
- A spend cap across all your projects: `adlib budget --global 50 --period month` (or day, week). Every spend checks both the project cap and the global cap, on autopilot too, and autopilot will not start if the ad does not fit.

### Formats in beta
- Every format ships in beta: it works end to end, and is marked validated once it has produced publishable ads on a model pair. Validated formats arrive with `adlib update`.

### Creative direction for every video
- After the concept, your agent writes the creative direction of the video (`adlib direction`): the big idea, tone, visual language, palette, typography, motion, camera, sound and the rules of this video. Prompts, motion scenes and sound effects follow it, and the final check judges the video against it. Nothing is added just because a tool can make it.

### More ideas
- 17 new formats: unboxing, before-after, flash-sale (with a live countdown), product-catalog (4:5), app-walkthrough, release-notes, case-study (B2B), restaurant, real-estate, event-promo, tutorial, edu-explainer, podcast-clip, recruiting, christmas, black-friday and mothers-day. 29 in total.
- `adlib ideas`: after the facts, your agent proposes 6 really different videos for your product (format, angle, style pack and art style, with the hook and why) and applies the one you pick.
- Formats of your own: `adlib formats copy` to start from one, `adlib formats from-reference` to turn a video you like into a reusable format, `adlib formats check` to validate. They live in ~/.config/adlib/formats/.
- New motion template `countdown`: a live clock ticking down to the end of an offer or an event.
- `adlib cutout <photo>`: removes a plain background locally and for free; the new motion template `product` floats the cut-out product over the brand's moving colors with bubbles, sparkles or particles.
- Motion graphics are open: when no template fits, your agent writes its own HTML/CSS scene (template `html`) and adlib renders it frame by frame, with your brand colors, fonts and files. Motion-only formats also accept your own clips from brand/footage/.

### Voice-over everywhere
- Every format allows a voice-over: generated, your own recording, or none. UGC works with any video model: with a model that speaks, the creator talks with lip sync; with a silent one, a natural voice-over tells the story while the creator uses and shows the product.
- adlib knows which video models make their own sound and which clips carry it, so your agent never ends up with a mute ad or two voices at once.
- The end card no longer greys the whole frame: a soft band sits behind the text and the product keeps its colors.

### Creative direction
- Style packs (`adlib pack`): kinetic-type, clean-3d, bold-social, editorial and neon. Each sets the typeface (from Google Fonts), type scale, easing, speed, background sequence, transitions and sound palette, and guides your agent's shot plan.
- Your agent writes a short creative strategy before the concepts, and each of the 3 concepts uses a different angle from a library of 16 (demo-first, before-after, mini-story, old-vs-new, how-to, sensory, humor…). adlib remembers the angles of your latest ads so they do not repeat.

### Motion graphics
- Any shot can be motion graphics rendered by code (headless Chrome, frame by frame): kinetic titles (slide, word pop, typing, a dashed chip), rotating words, a prompt bar that types, animated stats, benefit lists, real screens of your site or app in a phone or browser frame with zoom and highlight, a logo reveal and an offer card. Exact text and numbers, your brand colors and font, no generation cost.
- Mix motion graphics with generated shots and real footage in the same video; on autopilot your agent picks the medium of each shot.
- New formats: `motion-explainer` (16:9) and `motion-social` (9:16), all motion graphics; `product-3d`, a premium 3D product launch mixing generated 3D shots and motion type.
- New art style `3d-product`.

### Publishable
- The same person stays identical across shots: each shot can use an earlier shot's image as a reference.
- `adlib concepts --check` rejects numbers and hype claims that are not in your brief or on your site.
- `adlib qa`: the final check before publishing. It measures size, length, sound, loudness, black and frozen segments, and your agent reviews a contact sheet of the finished ad against a publishing checklist; failed shots are redone (autopilot does it on its own).

### Models and providers
- Google Gemini (images, video, voice, music), Higgsfield (images and video) and ElevenLabs (voice and music) with your own keys.
- `adlib models` and `adlib use` choose image, video, voice and music models separately, with the cost per ad.

### Setup
- The installer explains everything to the coding agent that runs it and installs adlib's instructions for Claude Code and Codex.
- `adlib setup` shows where to get each key; `adlib doctor` checks everything.
- License: `adlib activate`, `adlib license`, `adlib deactivate`. One-time payment, no expiry.
- Every command shows the adlib version and, once a day, whether a newer one exists. `adlib update` installs it (checksum-verified), shows what changed and refreshes your agent's instructions.
