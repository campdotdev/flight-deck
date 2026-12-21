---
name: project-knowledge
description: Check whether a project's glossary, architecture decision records (ADRs), and guidance still match the code. Use when someone wants to document a lasting decision, define a shared term, or reconsider a project rule. For a recap of earlier work, use catch-up.
---

# Preserve project knowledge

Stay within the current task when applying the [shared principle](../../PRINCIPLES.md#preserve-project-knowledge). For a question or an audit, report what you found and stop. A request to explore an idea, save a spec, or prototype a change leaves the glossary and decision records alone.

## Check what the project already knows

Follow the repo's conventions. By default, look for relevant terms in `GLOSSARY.md` and architecture decision records in `docs/adr/`. If `GLOSSARY-MAP.md` exists, follow it to the affected area. If records are absent, continue without creating empty files or asking for setup.

Compare the documented intent with the implementation and its tests. When the reason matters, check relevant issue discussion, history, or dependency documentation within the access allowed for this task. Distinguish what someone decided from what you inferred. A difference between code and an accepted decision could be a bug.

## Decide what belongs where

Ask whether someone working on a different feature will need this knowledge later.

- **Feature behavior.** Keep it with the spec or issue. Leave tentative choices in the conversation unless the developer asks to save them.
- **Shared term.** Reuse the project's name. When a new distinction matters across features, define it briefly in the glossary. Use an example if two terms are easy to confuse.
- **Recurring mistake.** Look for a way to prevent it through the design, a type, a test, or a lint rule. Check whether the proposed safeguard catches the mistake while allowing valid alternatives. Keep broader changes outside the current task as suggestions.
- **Lasting design choice.** Use an ADR when a future change depends on understanding the tradeoff. Link to an existing decision if it already covers the case.

For example, a favorite resuming on hover belongs in its feature spec. The meaning of "Scene quality" belongs in the glossary. Why the whole scene shares one resolution cap belongs in an ADR.

## Reconsider a decision

Name the original reason and the evidence that puts it in doubt. For example, check whether the repo's installed library version handles the case that once required a workaround. Test the original failure when the task permits. Explain what would improve, what could break, and what remains uncertain.

Discuss a new or changed architectural direction with the developer before adopting it. If they already settled that exact choice, carry it forward without asking again. Tentative agreement leaves it open. In an unattended flow, follow its rules for unresolved decisions.

## Keep records current

During implementation or requested maintenance, update affected glossary entries and factual guidance as part of the change. Preserve unrelated edits. If the task permits documentation changes, record agreed architectural decisions in the repo's format. Include the reason, alternatives considered, consequences, and any known reason to revisit the choice. Never invent a rationale.

When a decision changes, preserve the old reasoning and link it to the decision that supersedes it. Update affected guidance and check that examples and links still hold. Flag any conflicting automated rule before changing what it enforces. Report material changes and unresolved conflicts briefly.
