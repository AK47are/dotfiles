Generate several radically different UI variations on a single route, switchable from a floating bottom bar. The user flips between variants in the browser, picks one (or steals bits from each), then throws the rest away.

## When this is the right shape

- What should this page look like?
- I want to see a few options for this dashboard before committing.
- Try a different layout for the settings screen.
- Any time the user would otherwise spend a day picking between three vague mockups in their head.

## Two sub-shapes — strongly prefer sub-shape A

A UI prototype is much easier to judge when it's butting up against the rest of the app. Default to sub-shape A whenever there's a plausible existing page to host the variants. Only reach for sub-shape B if the prototype genuinely has no nearby home.

### Sub-shape A — adjustment to an existing page (preferred)

The route already exists. Variants are rendered on the same route, gated by a ?variant= URL search param. The existing data fetching, params, and auth all stay — only the rendering swaps. This is the default; pick it unless there's a specific reason not to.

### Sub-shape B — a new page (last resort)

Only use this when the thing being prototyped genuinely has no existing page to live inside. Create a throwaway route following whatever routing convention the project already uses. Same ?variant= pattern.

## Process

### State the question and pick N

Default to 3 variants. More than 5 stops being radically different and starts being noise — cap there. Write down the plan in one line, in the prototype's location or a top-of-file comment.

### Generate radically different variants

Draft each variant. Hold each one to the page's purpose, the data it has access to, and the project's component library / styling system. Variants must be structurally different — different layout, different information hierarchy, different primary affordance, not just different colours.

### Wire them together

Create a single switcher component on the route that reads ?variant= from the URL and renders the corresponding variant component.

For sub-shape A (existing page): keep all the existing data fetching above the switcher; only the rendered subtree changes per variant.
For sub-shape B (new page): the throwaway route under /prototype/<name> mounts the same switcher.

### Build the floating switcher

A small fixed-position bar at the bottom-centre of the screen with: left arrow, variant label, right arrow. Clicking an arrow updates the URL search param. Keyboard arrows also cycle when no input is focused. Visually distinct from the page. Hidden in production builds — gate on NODE_ENV check.

When done, surface the URL and the ?variant= keys. The user will flip through whenever they get to it.

Once a variant has won, write down which one and why in `.agents/NOTES.md`. For sub-shape A — delete the losing variants and the switcher; fold the winner into the existing page. For sub-shape B — promote the winning variant to a real route, delete the throwaway route and the switcher.

## Anti-patterns

- Variants that differ only in colour or copy. That's a tweak, not a prototype.
- Sharing too much code between variants. Each variant should be free to throw out the layout.
- Wiring variants to real mutations. Read-only prototypes are fine.
- Promoting the prototype directly to production. Rewrite properly when folding in.
