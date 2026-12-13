# Zhoenus

Unreal Engine 5.9 C++ game: a 6DOF spaceship flying-action game built around the `SaveThemAll` loop. Read `Docs/AGENT_BOOTSTRAP.md` before changing the game.

## gamerl

This repository is set up for gamerl v2 (https://v2.suricaterra.com), which builds the game from `gamerl.toml`, `environment/Dockerfile` and `.gamerl/game.sh`. The setup guide is https://v2.suricaterra.com/setup/SKILL.md.

- The platform builds and plays the `main` branch, on Unreal Engine 5.9.0, for Linux (the editor, which cooks) and Wasm (the game people play in the browser). Neither builds on this computer, so check a risky change on a branch first: push it (`HEAD:env-check`) and have the person build it on the platform.
- Pushing to the `gamerl` remote needs the platform's LFS endpoint named for that push alone, because the committed `.lfsconfig` sends every remote's large files to the local LFS server: `git -c lfs.url="$(git remote get-url gamerl)/info/lfs" push gamerl <branch>`. Pushes to the other remotes stay as they are.
- `environment/` is the image's build context: a change to any file in it rebuilds the image, so keep build scripts in `.gamerl/`.
- List every asset the person did not make in `ASSETS.md`, with where it came from and its license, when you add it.

## Commit every turn, with its prompt

When you work with a person in this repository on their own computer, end every turn (every time you finish answering them) with one commit, even when you changed nothing, so each of their prompts is recorded in the history:

1. `git add -A`, then `git commit --allow-empty -F <message file>`. Never `--no-verify`, never amend an earlier commit, and do not push unless they ask.
2. The message: a first line saying what changed in the imperative (`Add the pause menu`), or `No changes: <what the turn was>` when nothing changed; a blank line; then one trailer line, `Gamerl-Turn: ` followed by one line of JSON: `{"prompts": [...], "agent": "<your CLI, e.g. claude-code, codex, opencode>", "model": "<your model id>"}`.
3. `prompts` holds every message the person sent in the turn, in order, each verbatim and complete: the first one and any they sent while you worked. Build the JSON with a JSON encoder (`python3 -c 'import json,sys; print(json.dumps(...))'`), never by hand, so quotes and newlines are escaped. Replace anything secret in a prompt (a key, a token, a password) with `[redacted]`.
4. If a commit fails (a hook, a conflict), say so and fix it in the same turn rather than skipping it.

## Unreal Engine games only

The platform compiles this game with clang on Linux for the Linux editor and the Wasm game, not with Visual Studio's compiler, and its cook fails on any error it logs. Write C++ that clang accepts with warnings as errors: `for (const auto& X : Items)` rather than copying each element, no loop that always exits on its first pass, no declaration in parentheses inside an `if` condition, the full header included for every `TWeakObjectPtr` or `TObjectPtr` type, out-of-line definitions that match their declarations exactly, editor-only code in an `Editor` module rather than the game's runtime module, and no physics or engine calls in constructors (use `BeginPlay` or `OnConstruction`). Use only plugins that build for Wasm.

## This repository is the game agent's

Work here only on the game: never use the gamerl platform's MCP tools from this repository, and never read or bring in the platform's tasks, rubrics, verdicts, notes or model runs. Writing tasks and reviewing them is the platform agent's work, in its own folder and session (the setup guide, "Two agents, kept apart").

This applies only to a person working with you in a git repository. In an automated run (no `.git` folder, or no person giving you requests, as in a model's attempt or a judge on the platform) do not commit and ignore this section.
