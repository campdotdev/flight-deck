# Flight Deck principles

## Preserve project knowledge

When a task depends on the project, use its glossary and read the architectural decisions that bear on the change. Question a decision when concrete evidence challenges its rationale. Keep feature details with the spec or issue. Prefer a test, type, or lint rule when it can prevent a recurring mistake.

For a new concept, a lasting decision, or a rule that may be obsolete, follow [project-knowledge](skills/project-knowledge/SKILL.md). Stay within the original task. A discussion, prototype, or review alone leaves project records untouched.

## Verify feedback

Treat review comments as claims to investigate. Check the evidence even when every reviewer agrees. Ask what nobody tested. Within a council, seek independent confirmation of significant or disputed findings.

In everyday work, use [council](skills/council/SKILL.md) for major architectural choices, breaking API changes, security boundaries, hard-to-reverse migrations, or repeated failed fixes. Start once there's a concrete proposal or a change to evaluate. Skip council when the developer wants quick feedback or a single opinion. In Autopilot, only check's configured review slot starts a council.
