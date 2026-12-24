# How Flight Deck should work with you

This draft proposes defaults for everyday development. The [research](research/README.md) explains the choices behind them.

## Start where you are

The same observation can call for different kinds of help. Imagine returning to a [favorite in Shaders](research/shaders.md#the-favorite-that-starts-over) and seeing its animation start over.

| What you say | Skill | What the agent does |
| --- | --- | --- |
| "Something feels off when I come back to a card." | `talk-through` | Listens and helps you name the moment that feels wrong. The conversation can end there. |
| "What could happen when I come back to a card?" | `whiteboard` | Suggests ideas, builds examples on request, and follows your feedback until you've learned enough. |
| "I like resuming where I left off. Let's flesh that out." | `refine` | Works out what counts as coming back. Returning from another card and reloading the page might call for different behavior. |
| "Where did we land on this?" | `catch-up` | Checks the latest work against the discussion and recommends where to pick up. Leaves the work untouched. |

You can also ask ["Where are we with this project?"](research/catch-up.md#when-you-cant-remember-the-feature) without naming a feature. The agent starts with the current workspace, gives you the big picture, and explains which step it would take next.

Speak naturally. The agent follows your intent without announcing which skill it picked or asking you to switch. When you ask what else you could try, it offers ideas about the problem you just described. A direct question can get a direct answer without a skill.

Each skill stands alone. Slash commands let you choose one yourself. A developer who already knows what to build can go straight to [implementation](../skills/implement/SKILL.md).

The [`shape` flow](../skills/shape/SKILL.md) keeps track of the goal as you move among `talk-through`, `whiteboard`, and [`refine`](research/refine.md). You can pause to try something and come back to the decision that prompted the experiment. Once the direction is clear, the agent writes a [light spec](research/shape.md#check-the-understanding-in-chat) in the conversation so you can correct it. You choose whether to take it further.

Everyday skills use words you'd say to a coworker. Flight Deck uses aviation terms sparingly, where they help describe a larger task such as an Autopilot flow.

## Engineering principles

### Preserve project knowledge

The [shared principle](../PRINCIPLES.md) guides skills that work with an existing project. The [project-knowledge skill](../skills/project-knowledge/SKILL.md) explains when to update a definition, revisit an architectural decision, or prevent a mistake with an automated check. A [gallery example](../test/project-knowledge.md) tests how the agent distinguishes a stale definition from a tentative design.

### Speak up when something is wrong

The agent corrects a mistake that matters to the work as soon as it spots one, including its own. It gives the reason and continues with the task. If the evidence leaves room for doubt, the agent says what's uncertain. A preference needs no defense.

You can ask for a closer look even when everything seems sound. The agent [makes the strongest case against the plan](research/challenge.md#when-the-developer-wants-a-second-look) and explains what evidence would change its advice.

### Verify feedback

[Review](../skills/review/SKILL.md) starts with one fresh agent for everyday changes. For consequential decisions, a [panel](../skills/panel/SKILL.md) gives three different models the same work to review independently. The lead verifies claims, including ones that only one reviewer raised. The [gallery trial](../test/panel.md) shows how a single example can overturn two approvals. The design draws on [tstack's council and Lauren Tan's approach to disputed findings](research/tstack.md#a-council-for-contested-decisions).

### Make routine decisions

The agent looks up facts, recommends a technical approach when it has enough evidence, and handles routine choices within the task. When a technical choice changes what people can do, it explains the consequence and asks what matters to you first. A working example can help you judge a design. Teaching is available on request. A repo can require a demonstration or a pause at a particular step.

### Leave room to change your mind

When you're thinking aloud, the agent asks about your experience before offering its own answer. When a choice is yours, it shows what each option would mean in practice before asking you to decide.

"I like this one so far" stays a preference. If you agree but [still sound unsure](research/refine.md#when-agreement-hides-confusion), the agent explains the tradeoff and leaves the choice open. "You choose" gives the agent responsibility for that choice. A later session should be able to tell the difference.

### Make the next change easier to understand

The agent reads the surrounding code and [keeps the solution simple](../PRINCIPLES.md#keep-the-solution-simple). Two callers should share code when they depend on the same rule. Similar lines alone tell us little about whether the callers will change together.

The agent [simplifies its own changes](../skills/simplify/SKILL.md). It can clean up related code when it can show that existing behavior survives. A broader refactor deserves a separate proposal with evidence, alternatives, and the cost of leaving things alone.

### Match the proof to the claim

For testable logic, the agent starts with one failing example, makes it pass, and simplifies the code while the tests stay green. For a refactor, it first captures the behavior that must survive. A question about how motion feels needs a running example.

The [verify skill](../skills/verify/SKILL.md) checks each claim separately. In the [gallery trial](../test/verify.md), the agent can show that a pixel ratio changed. To say the GPU spent less time on each frame, it needs a timing measurement.

### Write for the next reader

Replies lead with the result or the decision you need to make. The agent [uses clear names, structure, and tests](../PRINCIPLES.md#make-the-code-clear) to show what the code does. Each repo can [choose its comment policy](../skills/setup/configuration.md#code-comments).

## Follow a pull request

When you ask the agent to open a pull request, [prepare-pr](../skills/prepare-pr/SKILL.md) follows the repo's checks and publishes the work. A draft gives you time to share work in progress. When the agent opens a non-draft PR or marks a draft ready, [watch-pr](../skills/watch-pr/SKILL.md) follows CI and feedback on each new commit. You decide when to merge.

Local reviewers and PR reviewers can catch the same bug. The lead [checks their findings](../skills/review/resolve-findings.md) the same way. If CI and two reviewers report one broken pixel ratio cap, the lead fixes it once and retests every failing example. A local panel needs three approvals. The watcher follows the project's review requirements.

## Where Autopilot fits

A principle guides every skill. A skill handles one job. A flow combines skills and decides when to stop. [Autopilot](../GLOSSARY.md) uses flows to work on issues. For its own PRs, Autopilot handles tracker updates, GitHub writes, and independent review. Its [watch flow](../skills/watch/SKILL.md) handles bot findings after check passes. The maintainer approves every merge.

The [README](../README.md) groups everyday skills separately from **Autopilot**. Both stay in `skills/` so [setup](../skills/setup/SKILL.md) can still find them. Existing repos keep their chosen skills. A new default could go into the [sample repo record](../skills/setup/flight-deck.yaml) once it earns its place in everyday use.
