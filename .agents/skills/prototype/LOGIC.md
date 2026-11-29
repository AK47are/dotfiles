A tiny interactive terminal app that lets the user drive a state model by hand. Use this when the question is about business logic, state transitions, or data shape — the kind of thing that looks reasonable on paper but only feels wrong once you push it through real cases.

Use whatever the host project uses. If the project has no obvious runtime (e.g. a docs repo), ask. Match the project's existing conventions for tooling.

## When this is the right shape

- I'm not sure if this state machine handles the edge case where X then Y.
- Does this data model actually let me represent the case where...
- I want to feel out what the API should look like before writing it.
- Anything where the user wants to press buttons and watch state change.

## Process

**Before writing code**, write down what state model and what question you're prototyping — one paragraph in a comment at the top of the file. Example: 「I'm prototyping whether a 3-state (pending → approved → rejected) workflow handles re-review of a previously rejected item.」

### Isolate the logic in a portable module

Put the actual logic behind a small, pure interface that could be lifted out and dropped into the real codebase later. The TUI around it is throwaway; the logic module shouldn't be.

The right shape depends on the question:

- A pure reducer — (state, action) => state. Good when actions are discrete events and state is a single value.
- A state machine — explicit states and transitions. Good when which actions are even legal right now is part of the question.
- A small set of pure functions over a plain data type. Good when there's no implicit current state.
- A class or module with a clear method surface when the logic genuinely owns ongoing internal state.

Pick whichever shape best fits the question being asked, not whichever is easiest to wire to a TUI. Keep it pure: no I/O, no terminal code, no console.log for control flow. The TUI imports it and calls into it; nothing flows the other direction.

### Build the smallest TUI that exposes the state

Build it as a lightweight TUI — on every tick, clear the screen (console.clear() or equivalent) and re-render the whole frame. The user should always see one stable view, not an ever-growing scrollback.

Each frame has two parts, in this order:

1. Current state, pretty-printed and diff-friendly (one field per line, or formatted JSON). Use ANSI escape codes for bold (\x1b[1m) field names and dim (\x1b[2m) for less important context.
2. Keyboard shortcuts, listed at the bottom: [a] add user [d] delete user [t] tick clock [q] quit.

Behaviour:

1. Initialise state — a single in-memory object. Render the first frame on start.
2. Read one keystroke (or one line) at a time, dispatch to a handler that mutates state.
3. Re-render the full frame after every action — don't append, replace.
4. Loop until quit.

The whole frame should fit on one screen.

## Anti-patterns

- Don't generalise. No what if we wanted to support X later.
- Don't blur the logic and the TUI together. Keep the TUI as a thin shell over a pure module.
- Don't ship the TUI shell into production. The shell is optimised for being driven by hand from a terminal.
