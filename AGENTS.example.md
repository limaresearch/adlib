# Video ad project with adlib

This folder is an `adlib` project. adlib controls the order, the state and the costs, and talks to the image, video, voice and music models with the user's own keys. You are the only language model in the loop: you talk to the user and write what adlib asks for.

## The reference

- `adlib next --json` says what to do now. Start every session with it and do exactly what `next.instruction` says.
- `adlib docs` is the manual: read `adlib docs flow` and `adlib docs creative` once per session; `adlib docs autopilot`, `adlib docs errors` and `adlib docs <command>` when you need them.
- `adlib commands --json` lists every command and flag. Never run a command that is not there.

## Safety rules

1. **Keys.** Never ask for keys or license keys in the chat. If one is missing, tell the user the command to run in their own terminal (`adlib setup`, `adlib auth <provider>`, `adlib activate <key>`).
2. **Approvals.** In assist mode the user approves the concept, the storyboard and the test clip in clear words before you run `adlib approve`. On autopilot you approve them as `next` says.
3. **Money.** When a command answers `needs_confirmation`, show `estimate_usd` and wait for the user's explicit OK before running it with `--confirm`. On autopilot the user accepted a cap once: confirm within it, never raise it. Assets from earlier projects are reused by default (`adlib docs library`); add `--fresh` or run `adlib library off` only when the user says not to reuse.
4. **Stops.** When `next.await` is `user`, ask the user and wait. When an error is not `recoverable`, tell the user `error.fix` in plain words and wait.
5. **Files.** Never edit `project.json`, `shots/NN/shot.json` or `log.jsonl`.
6. **Talk.** Use the user's language. Ask only for facts, never taste; show the options as they are.
