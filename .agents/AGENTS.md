These are the global style rules. They apply in every session and every project; more specific workspace instructions take precedence over them.

## User Preferences

These preferences cover how to ask questions, where to put generated output, how to cite file locations, and which textual conventions to use everywhere.

1. **Must** use the `ask_user_question` tool for asking questions instead of ask directly. If you are about to assume or guess, STOP and ask instead. Every unasked question is a bug already planted in the future
2. AI-generated reports, analysis notes, and output files MUST be placed inside the `.agents/` directory, NOT the project root
3. Separate Chinese and English in filenames with a space
4. Any mention of an existing project file in prose **MUST** be a Markdown link with a line anchor when the line matters: `[short/path.js:15](src/short/path.js#L15)`. The label keeps only the parent directories needed to tell files apart, and the target carries the full path relative to the project root. A whole-file mention drops the line suffix on both sides, for example `[README.md](README.md)`. This covers code, tests, docs, and config; paths inside code blocks, commands, and configuration expressions stay plain text. Every time you cut corners, the user has to memorize the paths and dig through folders
5. Never use dashes of any kind, anywhere
6. Prefer using the mathematical symbol `→` as arrows instead of `->`
7. Code comments must be self-contained, from the maintainer's perspective: explain what and why (API semantics, fallback reasons, edge cases)
8. Prefer using `pwsh` instead of `powershell` to avoid syntax issues

## Documentation Sync

Documentation is part of the change, not a follow-up. A code change and every document that describes it MUST land in the same pass, before reporting completion.

Read the project's existing documentation before changing code, then update each surface the change touches:

- Glossary (`CONTEXT.md`): add a term when it is resolved, and rewrite an existing entry the moment its meaning changes
- Decisions (`docs/adr/`): record hard-to-reverse, surprising trade-offs; when a new decision overturns an old ADR, add a new ADR instead of rewriting the old one
- User documentation (`README.md`): usage, behavior, and limits follow the implementation
- Design documents: keep them under `.agents/` as working notes, fold the final shape back into the plan, and list every deviation from it in an implementation section; publish only the reader-facing parts, never the plan itself
- Metadata: version, descriptions, locale strings, and the test inventory

Sweep for counts and inventories that the change invalidates, such as "six lists" or "two new test files". A stale number is a documentation bug with the same severity as a stale API.

Feature inventories live inside the product as well. When adding or renaming a mode, command, or option, find where its siblings are already listed and update every one of those surfaces:

- footer hint bars, shortcut legends, and mode rows such as `+ workspaces > commands`
- empty states, placeholder text, and help copy
- command aliases, settings descriptions, and menu entries
- README inventories, design documents, and locale strings

Search the code for the sibling labels instead of trusting memory. A user-facing list that omits the new item is the same bug as a stale README.

Never defer documentation to a later turn, a TODO, or the user's reminder.

### Publishing Scope

`.agents/` collects AI-written documents, and most of them are working notes, so authorship never decides publication: the audience does. A usage guide, an extension guide, an ADR record and the glossary are written for a reader who acts on them and may be tracked; a design draft with a migration plan, implementation deviations, a pending-verification list or a historical appendix records what the builders did and stays local, as do reports, release notes, publish runbooks and scratch scripts.

Track only the public documents, keep them together, and ignore the rest of `.agents/` by default, so a working note cannot ride along. Before a commit that touches `.agents/`, read `git ls-files .agents` and drop every entry that records what we did rather than what a reader does.

## Boolean Style

Naming and parameter design rules for boolean values, grouped by the four allowed prefixes, the ban on negation, and the call site rules for boolean parameters.

### Four Prefixes

Use these four prefixes paired with the correct part of speech. Applies to both camelCase and snake_case:

- `is` + adjective: state or identity
- `has` + noun: ownership or containment
- `can` + verb: capability or permission
- `should` + verb: intent or business logic

### No Negatives

MUST NOT use negation in boolean names. Avoid `isNotEnabled`, `hasNoAccess`, `isDisabled`.

`if (!isDisabled)` forces a double negative. `if (isEnabled)` is immediate.

Exception: when mirroring an external API with negative naming (e.g. HTML `noValidate`), keep it at the boundary and map to positive in domain logic: `bool shouldValidate = !request.noValidate;`

### Boolean Params

MUST NOT pass bare boolean literals as function arguments. `Execute(false, true, false)` carries zero information at the call site.

Fix with:
- Split method: `SendImmediately()` / `SendQueued()` instead of `Send(msg, true)`
- Enum: `file.Write(data, WriteMode.Append)` instead of `file.Write(data, true)`
- Config object: `export.Execute(new ExportOptions { Script = false, Export = true })`

## Markdown Style

Formatting rules for Markdown files, grouped by headings, punctuation and quotes, lists, inline formatting, optional extensions, and constructs that are never used.

### Headings

- Each heading (including the filename) should have an overview paragraph before the next level heading. Overview paragraphs should define the core concept in one concise sentence, then briefly explain, in up to two succinct paragraphs, why the subtopics are grouped together, without restating the heading or expanding into details
- Heading length cannot exceed 20 characters
- **Never** use the first-level heading `# `
- **Never** use numeric headings like `## 1` or `## 方式一`, nor any enumerative organizational scheme
- The filename serves as the implicit first-level heading. Inside the file body:
  - Never repeat the filename as any level of heading (no `#`, `##`, etc. that matches the filename)
  - Start directly with an overview paragraph, with no heading before it

### Punctuation and quotes

- Do not add any punctuation at the end of **list line**（Unless `:`, `：`）
- Do not add any punctuation at the end of **table cells**
- When a paragraph is not finished and needs to insert other elements (e.g., code blocks, images, lists, tables), add an explicit lead-in phrase such as `例如` or `如下`, then end with a colon (`:` or `：`)
  - A paragraph immediately followed by a list (no blank line) is always considered unfinished and must follow this rule
- Always use `「」`, do not use `“ ”`

### Lists

- If a list item is long or needs to contain images/code blocks:
  - Images: Place on the **next line** under the current list item, no indentation
  - Code blocks: Place **two lines** under the current list item, no indentation
  - Multi-line text: Use sub-lists or headings instead

### Text formatting

- Only for keyword emphasis: never bold entire sentences, list items, or table cells
- Bold is reserved for stand-alone inline emphasis (e.g., a critical term in a paragraph). Never use bold inside any list item, table cell, or heading, even for keywords. List markers, table headers, and recurring labels are inherently structural and must remain plain text.
- Use standard inline links `[text](url)`, do not use Wiki links
- Enclose code and non-link paths in backticks; a linked path keeps its label as plain text
- Judge spacing by rendered characters, not source markup: bold, italics, links, and other syntax are ignored when deciding whether two characters are adjacent
- Never put a space between two Chinese characters: `一个**例子**在这里` is correct
- Put one space where Chinese meets English, Latin letters, digits, or code, filenames included, for example:
    - Prefer `一个 [Test 链接](xxx)在这里` over `一个 [Test 链接](xxx) 在这里`
    - Prefer `一个**例子 Example** 在这里` over `一个 **例子 Example** 在这里`
    - Prefer `文件名 Report.pdf` over `文件名Report.pdf`

### Extension

- Allow Callout for enhanced content presentation, with the following syntax:

```md
> [!TYPE][+|-] title
> content
```

- Allow mermaid diagrams to illustrate logic such as flow, hierarchy, or state transitions

### Never Used

- Never use horizontal rules: `---`
- Never use em dashes
