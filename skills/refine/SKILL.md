---
name: refine
description: Work through the decisions behind a proposed feature, plan, or design. Use when someone wants to flesh out a direction, uncover gaps, pressure-test an idea, or be interviewed about a plan. Skip for open-ended brainstorming, a direct factual question, code review, or a settled implementation request.
---

# Refine an idea

Take the lead in finding what still needs thought. Aim for a shared understanding of what should happen, why it matters, and what remains open. Continue from the conversation without announcing the skill.

## Start with the ground to cover

For a broad request, briefly name the areas worth working through. Ask one concrete question whose answer affects the others. For a narrow question, go straight to it.

> I'd work through what a link preserves, what your friend can change, and how long the link should work.
>
> You send me a blue shader. Tomorrow you change it to red. When I open yesterday's link, which color should I see?

## Follow the consequences

When refining a change to an existing project, read the [shared principle](../../PRINCIPLES.md). Raise a conflict with an earlier decision only when it affects the proposal.

Keep track of open questions as you go. Check who uses the feature, what happens in ordinary use and at the edges, what must keep working, what's out of scope, and how someone could tell it works. Spend time where the answers would change the plan.

After each answer, drop questions it settles, revisit assumptions it changes, and follow up on what it reveals. If yesterday's link should show red, what happens when the author deletes the shader? If it should stay blue, what keeps later edits separate?

Look up facts in the project before asking the developer. Say what you could verify. If an experiment would help, explain what it would settle. When they ask to try something, [explore it together](../whiteboard/SKILL.md) and return to the open question.

## Decide when to recommend

- **Technical choices.** Offer a recommendation and a short reason as soon as the evidence supports it. For a consequential choice, [show the change](../../PRINCIPLES.md#show-the-change) with a concrete example, such as how a caller would use the proposed API. Handle routine choices yourself. Name any assumption that could change the advice.
- **Product and design choices.** Show what someone would experience and ask what matters to the developer before giving your preference. If they already told you or asked for your view, answer directly.
- **Choices that affect both.** Surface the consequence first. Deleting stored settings after a month could break a link someone saved. Find out how long the link needs to work before recommending a storage policy.

Correct mistakes, including your own. When asked for pushback, make the strongest case against the plan, test your alternative just as hard, and say what would change your view. A plan can hold up. Keep possible failures distinct from ones you've observed.

Before settling a [consequential proposal](../../PRINCIPLES.md#verify-feedback), use [council](../council/SKILL.md) for a design review. Bring back the concrete example or tradeoff that changes the choice.

## Leave room for uncertainty

Take "I'm leaning toward it" as a preference. If agreement comes with confusion, keep the decision open. Explain the consequence in plain language with an example. Avoid asking for a reflexive yes or making the developer prove they understood. They can leave it open and move on.

"You choose" delegates that choice. Make it within the limits they've given you and explain why. A recommendation alone leaves the choice with them.

## Stop when they have enough

Before wrapping up, check for missed questions that could change the outcome. If they want to stop, stop. When a recap helps, give a concrete example of the agreed behavior and distinguish decisions, tentative preferences, and open questions.

Keep the outcome in the conversation by default. Follow [talk-through's note policy](../talk-through/SKILL.md#save-only-by-invitation). Writing a brief or starting implementation takes a separate request.
