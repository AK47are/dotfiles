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

Every entry the TUI `/` palette lists, in the palette's own wording, so a name absent here does not exist. Match the intent to the narrowest command and answer with the full invocation, arguments included.

Sessions and history:
* `/new` Start a new session
* `/resume` `[session id|@claude|@codex]` Resume a different session
* `/fork` Fork this session, or open it in a multiplexer pane or window
* `/branch` (`/rewind`) Rewind to a previous message, keeping the old path as a branch
* `/tree` Navigate session tree (switch branches)
* `/rename` `[title]` Rename the current session (omit title to generate)
* `/move` `[<path>]` Move the current session to a different directory
* `/delete` Delete the current session and start a new one
* `/clear` Clear the conversation context in place, keeping the session
* `/pin` `[session id]` Pin or unpin a session at the top of the resume list
* `/session` Session management commands
* `/btw` `[question]` Ask a side question, or browse this session's BTW history
* `/seance` Consult a saved session without resuming it
* `/restart` Restart omp with the same launch flags, resuming this session
* `/quit` (`/q`) Quit the application
* `/exit` Exit the application

Modes and planning:
* `/plan` `[prompt]` Toggle plan mode (agent plans before executing)
* `/plan-review` Re-open the plan review for the latest plan (plan mode only)
* `/vibe` `[prompt]` Toggle vibe mode (direct persistent fast/good worker sessions; read-only toolset)
* `/goal` `[objective]` Toggle goal mode (persistent autonomous objective for this session)
* `/guided-goal` `[rough objective]` Have the agent interview you in chat, then set up goal mode
* `/loop` `[count|duration] [--while|--until '<cmd>'] [prompt]` Toggle loop mode: the next prompt re-submits after every yield, optionally bounded by a count or duration
* `/queue` `<message>` Queue a message for after the agent yields
* `/prewalk` Arm, restart, or cancel a one-shot model handoff
* `/retry` Retry the last failed agent turn
* `/handoff` `[focus instructions]` Summarize the session into a handoff document and compact in place
* `/ratchet` `[flow and goal]` Build (or reuse) an eval for an LLM flow, then hillclimb it unattended
* `/advisor` Toggle the advisor (a second model that reviews each turn and injects notes)
* `/todo` View or modify the agent's todo list
* `/force` (`/force:`) `<tool-name> [prompt]` Force next turn to use a specific tool
* `/omfg` `<complaint>` Forge a TTSR rule from a complaint to stop a recurring behavior
* `/cleanse` `[request] [--all]` Detect and fix project diagnostics with weighted parallel subagents
* `/tan` `<work>` Run a full background agent on tangential work

Models and service:
* `/model` (`/models`) Switch model for this session
* `/switch` `[model]` Switch model for this session (same as <alt+p>); accepts fuzzy ids, provider/id, @role, :level
* `/modelpreset` `[save|switch|delete|list] [name]` Save and switch model presets (role models + thinking level)
* `/effort` `[level]` Set reasoning effort (thinking level, intelligence) for this session; <shift+tab> cycles levels
* `/fast` Toggle fast service (OpenAI service_tier=priority or ultrafast, Anthropic speed=fast, Google priority)
* `/slow` Toggle slow mode: flex tier on OpenAI/Google; on Anthropic, continue at low priority after the Claude session limit
* `/extended-context` Toggle extended context windows
* `/skillful` Toggle listing available skills in the system prompt (session only)
* `/computer` Toggle the native computer-use eval prelude for this session
* `/browser` Toggle browser eval-prelude headless vs visible mode

Context and memory:
* `/compact` Manually compact the session context
* `/shake` Drop heavy content from context (tool results, large blocks)
* `/context` Browse context usage and detailed content
* `/fresh` Reset provider stream state without changing the local transcript
* `/memory` Inspect and operate memory maintenance
* `/stats` `[--port <port>] [--host <host>]` Launch the local stats dashboard
* `/tools` Show tools currently visible to the agent

Jobs and agents:
* `/jobs` Show async background jobs status
* `/pause` Freeze all agents (main, subagents, advisor) until resumed
* `/hub` (`/subagents`) Open the live Agent Hub (subagents, including finished ones)
* `/agents` Open the agents hub (per-agent model, prewalk, and advisor)

Files and output:
* `/git` `[revision]` Open the git UI (split diff viewer, staging, commit composer)
* `/local` `[name]` Open a session local:// file in $EDITOR (picker when no name given)
* `/copy` Pick text or code from the conversation to copy
* `/open` Open the last link from the conversation in your browser (or pick one with /copy)
* `/export` `[--themes] [path]` Export session to HTML file
* `/dump` Copy session transcript to clipboard (and write LLM request JSON to tmp)
* `/share` Share session via an encrypted link (share server or secret gist)
* `/trace` Open this session's trace in the stats dashboard
* `/record` Start or stop recording this screen to a replayable file (omp play)
* `/live` Start Codex-backed realtime voice mode
* `/dirs` List this session's workspace directories
* `/add-dir` `<path>` Add a workspace directory to this session (multi-root)
* `/remove-dir` `<path>` Remove a workspace directory from this session
* `/wt` (`/worktree`) `[<branch>]` Move this session into a new worktree, changes included

Config and integrations:
* `/settings` Open settings menu
* `/setup` (`/providers`) Open provider setup
* `/login` `[provider|redirect URL]` Login with OAuth provider
* `/logout` `[provider]` Logout from OAuth provider
* `/plugins` (`/plugin`) View and manage installed plugins
* `/marketplace` Manage marketplace plugin sources and installed plugins
* `/reload-plugins` Reload all plugins (skills, commands, hooks, tools, agents, MCP)
* `/extensions` (`/status`) Open Extension Control Center dashboard
* `/skills` Search, install, and update skills from the skills.omp.sh registry
* `/mcp` `<subcommand>` Manage MCP servers (add, list, remove, test)
* `/ssh` `<subcommand>` Manage SSH hosts (add, list, remove)
* `/security` Plan, run, inspect, import, and compare OMP-native security scans
* `/collab` `[start|view|list|stop|status] [relayUrl]` Share this session live via a relay
* `/join` `<link>` Join a shared collab session
* `/leave` Leave the collab session
* `/debug` Open debug tools selector
* `/changelog` Show changelog entries
* `/usage` Show provider usage and limits
* `/hotkeys` Show all keyboard shortcuts
* `/forget-approvals` Forget every file and folder approval Ask and remember has recorded

Bundled and local commands:
* `/init` Generate AGENTS.md for current codebase
* `/review` Launch interactive code review
* `/annotate` Annotate a diff or text from a file, prompt, latest reply, or session
* `/green` Generate a prompt to iterate on CI failures until the branch is green
* `/autoresearch` Toggle builtin autoresearch mode, or pass off / clear, or a goal message
* `/cmd` Translate an intent into the omp command that does it

Skills, one command per installed skill, folded under a single `skill:` row in the palette:
* `/skill:archify` Create validated architecture, workflow, sequence, data-flow, lifecycle/state, ERD, class, tree, timeline, and waterfall diagrams as standalone HTML
* `/skill:commit` Create git commits with automatically generated messages, splitting unrelated changes into separate commits
* `/skill:context7-docs` Fetch up-to-date documentation and code examples for any library, framework, SDK, or CLI tool
* `/skill:diagnose` Disciplined diagnosis loop for hard bugs and performance regressions
* `/skill:domain-modeling` Build and sharpen the project's domain vocabulary; read before terminology questions
* `/skill:dot` Commit dotfiles (bare repo) through skill://commit with a custom git command
* `/skill:exercise` Create exercise environments with test files, skeleton code, and a solution reference
* `/skill:grill-with-docs` Grill a design or plan and generate docs through skill://grilling and skill://domain-modeling
* `/skill:grilling` Interview first when requirements are vague; resolve ambiguity and align before touching code
* `/skill:officecli` Create, analyze, proofread, and modify Office documents (.docx, .xlsx, .pptx) through the officecli CLI
* `/skill:prototype` Build a throwaway prototype to settle a design, as a runnable terminal app or several toggleable UI variations
* `/skill:teach` Teach the user a new skill or concept
* `/skill:usql` Query any database (Oracle, PostgreSQL, MySQL) with usql after reading its skill specification

## Subcommands

A top level name often does too much on its own, so answer with the subcommand whenever the intent names one. Each line lists every subcommand the command accepts.

* `/security` plan, scan, status, cancel, scans, show, import, export, validate, compare, disposition
* `/setup` providers
* `/goal` set, show, pause, resume, drop, budget
* `/fast` on, ultra, off, status
* `/slow` on, off, status
* `/skillful` on, off, status
* `/extended-context` on, off, status
* `/computer` on, off, status
* `/prewalk` restart, off
* `/modelpreset` list, save, switch, delete
* `/advisor` on, off, status, dump, configure
* `/dump` all, anon
* `/collab` view, list, status, stop
* `/browser` headless, visible
* `/todo` edit, copy, expand, collapse, export, import, append, start, done, drop, rm
* `/session` info, delete, pin
* `/jobs` full, kill
* `/usage` show, reset
* `/changelog` full, last
* `/fork` pane, window, tab
* `/mcp` add, list, remove, test, reauth, unauth, enable, disable, smithery-search, smithery-login, smithery-logout, reconnect, reload, resources, prompts, notifications, help
* `/ssh` add, list, remove, help
* `/shake` elide, images, thinking
* `/memory` view, stats, diagnose, queue, sync, clear, reset, enqueue, rebuild, mm list, mm show, mm refresh, mm history, mm seed, mm delete, mm reload
* `/marketplace` add, remove, update, list, discover, install, uninstall, installed, upgrade, help
* `/plugins` list, enable, disable
* `/skills` search, install, installed, update
