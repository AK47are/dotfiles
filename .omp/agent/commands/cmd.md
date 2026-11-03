---
description: Translate an intent into the omp command that does it
argument-hint: <what you want to do>
side: true
---

Translate the intent below into the single omp operation that accomplishes it: $ARGUMENTS

Decide which surface it belongs to, and answer only with that surface:


| Surface | Shape | Example |
|---|---|---|
| TUI | `/command args` | `/jobs`, `/memory stats` |
| Terminal | `omp subcommand args` | `omp update --check` |
| Config | a key in `config.yml` | `mnemopi.autoRetain: false` |
| Environment | a `PI_*` or provider variable | `PI_EDIT_VARIANT` |


## TUI catalog

Sessions and history: `new` start a fresh session; `resume` open another session; `fork` fork or open in a pane/window; `branch` rewind keeping the old path; `tree` switch branches; `rename` retitle; `move` relocate the session; `delete` delete and start new; `clear` wipe context in place; `pin` pin in the resume list; `session` session settings and info.

Modes and planning: `plan` toggle plan mode; `plan-review` reopen the last plan review; `goal` persistent objective; `guided-goal` interview then set a goal; `vibe` read-only fast worker mode; `prewalk` one-shot model handoff; `loop` queue a message for after the yield; `queue` same, explicit; `tan` run a background agent on side work; `retry` retry the last failed turn; `handoff` summarize and compact; `ratchet` hillclimb an eval; `cleanse` fix project diagnostics; `omfg` forge a TTSR rule; `advisor` toggle the reviewing advisor; `todo` view or edit todos; `force` force a tool next turn.

Models and service: `model` switch model (alias `/models`); `modelpreset` save or switch presets; `effort` reasoning level; `fast` fast service tier; `slow` slow or flex tier; `switch` toggle fast tier; `extended-context` wider windows; `skillful` toggle skill listing; `computer` toggle computer use; `browser` headless vs visible browser.

Context and memory: `compact` compact; `context` inspect context usage; `shake` drop heavy content; `fresh` reset provider stream state; `memory` inspect and maintain memory; `stats` memory statistics; `tools` list visible tools.

Jobs and agents: `jobs` background jobs; `pause` freeze every agent; `hub` live agent hub; `agents` per-agent model and advisor.

Files and output: `git` git UI; `local` edit a `local://` file; `copy` copy text or code; `open` open the last link; `export` HTML export; `dump` transcript plus request JSON; `share` encrypted link; `trace` open session trace; `record` record the screen; `live` realtime voice; `dirs` list workspace roots; `add-dir` add a root; `remove-dir` drop a root; `wt` move into a worktree.

Config and integrations: `settings` settings menu; `setup` provider setup; `login` / `logout` OAuth; `plugins` manage plugins; `marketplace` plugin sources; `reload-plugins` reload everything; `extensions` extension dashboard; `skills` skill registry; `mcp` MCP servers; `ssh` SSH hosts; `security` native scans; `collab` share live; `join` / `leave` a collab room; `debug` debug tools; `changelog` release notes; `usage` provider limits; `hotkeys` keybindings; `forget-approvals` clear remembered approvals; `restart` relaunch resuming; `quit` / `exit` leave.

Bundled code commands: `review` review a PR locally; `annotate` annotate a diff or text; `green` CI status.

Many built-ins take subcommands, and they are the right answer when the intent is narrower than the top-level name. Examples include `/jobs kill <id>`, `/memory stats`, `/session pin`, `/security scan` and `/ssh add`.
