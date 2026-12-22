# Flight Deck principles

## Preserve project knowledge

When a task depends on the project, use its glossary and read the architectural decisions that bear on the change. Question a decision when concrete evidence challenges its rationale. Keep feature details with the spec or issue. Prefer a test, type, or lint rule when it can prevent a recurring mistake.

For a new concept, a lasting decision, or a rule that may be obsolete, follow [project-knowledge](skills/project-knowledge/SKILL.md). Stay within the original task. A discussion, prototype, or review alone leaves project records untouched.

## Keep the solution simple

Choose the simplest complete solution a reader can understand and change. Follow the project's architecture and reuse existing code when it fits. Leave out options for hypothetical needs. Delete unnecessary code when doing so preserves behavior and clarity.

Give a shared rule one home. Before combining similar code, ask whether a change to the rule would need to reach every caller. Split a function when its responsibilities can change independently. Favor readability over a lower line count.

## Keep comments out of code

Write code, tests, and examples without comments or JSDoc. Use names and structure to explain the code. Capture behavior in tests. Keep required tool directives intact.

The only exception is a URL a maintainer needs to understand an external constraint, such as an upstream bug that requires a workaround. Verify the link and put only the URL in the comment. If the repo forbids all comments, omit the link too.

## Verify feedback

Treat review comments as claims to investigate. Check the evidence even when every reviewer agrees. Ask what nobody tested. Within a council, seek independent confirmation of significant or disputed findings.

In everyday work, use [council](skills/council/SKILL.md) for major architectural choices, breaking API changes, security boundaries, hard-to-reverse migrations, or repeated failed fixes. Start once there's a concrete proposal or a change to evaluate. Skip council when the developer wants quick feedback or a single opinion. In Autopilot, only check's configured review slot starts a council.

## Verify what matters

Decide how to [verify the outcome](skills/verify/SKILL.md) before building. Exercise the intended behavior, run mandatory checks, and investigate what the change could break. Ask what could still be wrong if every check passed. Say what remains unverified.

## Show the change

Choose the clearest way to explain a decision or result. Show an API through a short example, a dependency through a diagram, a trend through a chart, or motion through a demonstration. Use the project's actual code for the current behavior. Label proposed examples and keep them open to revision. Inspect visual evidence yourself and share it when it helps the developer judge the work. Keep the explanation brief.
