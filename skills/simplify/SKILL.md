---
name: simplify
description: Clean up a change or named code while preserving behavior. Use for requests to simplify, remove unnecessary complexity, or make code easier to follow, and during implementation's final pass. A request for an opinion or review alone stays read-only.
---

# Simplify a change

Start with the requested code or the change under implementation. If the target is unclear, ask which work to simplify. For a question such as "Is this overengineered?", explain the concrete cost and stop without editing.

## Identify what must stay the same

Read the [shared principles](../../PRINCIPLES.md), repo rules, and [comment policy](../setup/configuration.md#code-comments). Trace the affected callers, tests, and data flow. Find an observable example of the behavior to preserve. Run it before editing or reuse a matching result from this task.

You may change directly related existing code when you can demonstrate that its behavior survives. Protect unrelated work. Leave a broader redesign for a separate decision. Mention it only when the cost matters to this task.

## Make the next change easier

Look for a specific source of confusion or work a future reader could avoid.

- Remove unused options, indirection, and speculative code after checking who depends on them. Keep public contracts, validation, error handling, accessibility, and resource cleanup intact.
- Reuse an existing component, project helper, or platform capability that covers the same cases. Check edge cases before replacing code.
- Combine copies of a rule when they must change together. Keep independent rules separate even when they look alike. Split by responsibility. A useful helper hides details the caller no longer needs to know.
- Use the project's vocabulary. Prefer a clear expression over a clever shortcut. Leave the code alone when the change would only trade one style for another.

For example, a quality preset chooses a pixel ratio cap. The renderer applies that cap to the current display on every resize. Combining those calculations at startup could leave a window stuck at the first display's resolution.

## Check the result

[Verify](../verify/SKILL.md) the same examples after editing. Check affected callers and the repo's required checks. If a simplification changes behavior, correct it or undo only your own edit. If you discover an existing bug, report it to the caller. Fixes need implementation scope.

During implementation, return the changes and evidence to the caller for final verification. On a direct request, summarize the improvement and any remaining uncertainty. Follow the repo's version control rules and leave changes uncommitted by default.
