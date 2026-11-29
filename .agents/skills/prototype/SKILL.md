---
name: prototype
description: Build a throwaway prototype to flesh out a design — a runnable terminal app for state/business-logic questions, or several radically different UI variations toggleable from one route.
disable-model-invocation: true
---

A prototype is throwaway code that answers a question. The question decides the shape.

## Pick a branch

Identify which question is being answered — from the user's prompt, the surrounding code, or by asking if the user is around:

- 「Does this logic / state model feel right?」 → [LOGIC.md](LOGIC.md)
- 「What should this look like?」 → [UI.md](UI.md)

The two branches produce very different artifacts — getting this wrong wastes the whole prototype. If the question is genuinely ambiguous and the user isn't reachable, default to whichever branch better matches the surrounding code (a backend module → logic; a page or component → UI) and state the assumption at the top of the prototype.

## Rules

1. Throwaway from day one, and clearly marked as such. Create a `prototype/` subdirectory next to the module or page being prototyped — e.g. `src/order/prototype/` for an order state machine. Name it so a casual reader can see it's a prototype, not production code
2. No reliance on real persistent storage. State lives in memory by default. Persistence is the thing the prototype is checking, not something it should depend on
3. Skip the polish. No tests, no error handling beyond what makes the prototype runnable, no abstractions. The point is to learn something fast and then delete it
4. Surface the state. After every action (logic) or on every variant switch (UI), print or render the full relevant state so the user can see what changed
5. Delete or absorb when done. When the prototype has answered its question, either delete it or fold the validated decision into the real code — don't leave it rotting in the repo

## When done

The answer is the only thing worth keeping from a prototype. Capture it in `./.agents/NOTES.md`.
