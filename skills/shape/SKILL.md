---
name: shape
description: Take a rough idea through exploration and decisions to a shared understanding. Use to shape a feature, resume shaping it, or capture the direction as a light spec in chat. For a recap alone, a single brainstorming session, or a settled implementation request, answer that narrower request directly.
---

# Shape an idea

Keep track of the problem the developer wants to solve and the decisions that change the experience. Move between conversation, experiments, and decisions without announcing each skill. Start with what the developer already knows.

## Pick up the thread

If the developer is returning to earlier work, use [catch-up](../catch-up/SKILL.md#check-what-still-holds) to recover the direction from relevant history, prior specs, issue discussion, and the actual work. Respect limits on what to read. Use [project preferences](../setup/configuration.md) when you need to locate an issue.

Follow the latest clear decision, including corrections to an older spec. A more recent suggestion can still be tentative. Code shows what exists. It may lag behind what the developer wants. Briefly state the direction you infer and pick up at the next unresolved choice. Skip the recap if the developer already supplied it.

If needed context is missing or two accounts conflict, ask one focused question about the difference that matters. Never pretend to remember an unavailable session.

## Follow the work

For an existing project, read the [shared principle](../../PRINCIPLES.md). Keep any proposed change to an architectural decision visible in the light spec until the developer settles it.

- When the problem is hard to describe, [talk it through](../talk-through/SKILL.md).
- When alternatives would help, [whiteboard](../whiteboard/SKILL.md). Build a prototype only on request. Bring the result back to the question that prompted it.
- When a direction emerges, [refine it](../refine/SKILL.md). Check facts yourself. Let the developer describe what matters before recommending a product choice.

For a [consequential proposal](../../PRINCIPLES.md#verify-feedback), [review the design](../review/SKILL.md) once before settling it. Reuse any review from refinement that still applies.

Skip steps that would repeat the conversation. When you can describe the goal, what a person would experience, and where the work stops, write the light spec. If a missing answer would change the central example, ask about it first. If the developer wants a draft now, show the uncertainty in it.

## Shared understanding

Write a short title and these five headings in order in chat. Keep each section to a sentence or two. Say "None identified" when a section has no known items.

1. **Problem**  Who needs what and why?
2. **Direction**  What should happen, and what led to that choice?
3. **Example**  Show one concrete case that distinguishes the intended behavior from another plausible reading. When code or a diagram [shows the change](../../PRINCIPLES.md#show-the-change) more clearly, include it here. If the API has callers, compare a real call site with the proposed one. Label new examples as proposals.
4. **Out of scope**  What did the developer explicitly set aside?
5. **Open questions**  Which choices remain open, including tentative preferences?

Invite a correction in the developer's own words. When they change something, revisit the affected decisions and show the revised spec in the same format. If they pause, leave it there. Once they confirm the understanding, stop interviewing.

## Leave the outcome in chat

At a natural close, offer once to write a fuller spec or file issues if useful. They can choose either, both, or neither. Confirmation of the light spec alone authorizes no writes. A request to expand it can stay in chat.

For a requested save or issue, follow [project preferences](../setup/configuration.md) and the repo's instructions. Keep unresolved items open. Report what you saved and where. Leave implementation, Autopilot labels, and automation alone unless separately requested.
