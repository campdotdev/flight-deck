# Flight Deck for everyday development

What if an agent writes a good test for the wrong requirement?

The first plan for [Shaders homepage favorites](shaders.md) allowed only one card to keep a canvas. Trying the feature changed the maintainer's mind. When someone returned to a card, the animation should pick up where it left off. Several canvases could stay mounted as long as only one favorite played.

**I would start with rubber ducking and whiteboarding.** An agent can help a developer name what feels wrong, compare alternatives, and carry the chosen behavior through to a test. The factory can take over once the maintainer wants to delegate a specific change.

The [draft conversations for `talk-through`](talk-through.md) explore when to listen, when to offer an opinion, and when to stop. The [whiteboard examples](whiteboard.md) explore what to build when a conversation can only get you so far. The [examples for `refine`](refine.md) show how the agent can uncover decisions that change what the developer wants to build.

This study records the December 2026 discussion. The proposal leaves the plugin unchanged.

## What the maintainer wants

The maintainer wants the agent to make routine decisions and do the work. Teaching is welcome on request. Individual repos can ask for more involvement. These preferences remain open to revision through use.

- Speak plainly. Start with the result, the reason, or the question that needs an answer. Spare the maintainer a running account of routine work.
- Leave room for uncertainty. A conversation can end with a clearer problem. A prototype can yield a preference the developer later revises.
- Read the existing design before editing. Choose names a reader will recognize, keep related code together, and make the next change easier to understand.
- Keep explanations out of code. The proposed exception is a URL that explains an external constraint. Respect stricter repo rules and keep required tool directives.
- Clean up the current change as part of the work. Offer larger refactors separately, with evidence and a reason to choose among alternatives. Similar text alone makes a weak case for sharing code.
- Keep skills useful on their own. Give the factory replaceable defaults and let the maintainer decide when to run it.

## A first trial

Each job has a different stopping point. A request can start anywhere in the table.

| What the developer needs | Skill | Enough to move on |
| --- | --- | --- |
| "Help me work out what's bothering me." | Rubber duck | The developer recognizes the problem in their own words, or wants to leave it open. |
| "What else could we try?" | Whiteboard | The developer has an answer through conversation, a prototype they asked for, or both. |
| "I like this direction. Let's flesh it out." | Refine | The developer and agent can describe what should happen in a concrete case and what remains open. |
| "I'm ready to build this." | Brief | One behavior has an example, a boundary, and a way to tell whether it works. The existing [factory brief](../../skills/brief/SKILL.md) supplies the format when an issue is needed. |
| "Make the change." | Implement | A small change passes its checks, fits the existing design, and reads clearly. |
| "Can you show me?" | Verify | Each claim has an observation or a specific gap. The maintainer knows what still needs judgment. |

The last three jobs can initially use the existing brief, the repo's implementation skills, and its tests. A Flight Deck verification skill would be worth trying next if agents keep mistaking passing tests for proof of the experience. A new test-driven development (TDD) skill would need to improve on a real implementation before replacing the current one.

The agent can [question a plan](challenge.md) during refinement or whenever the developer asks for a closer look. Teaching fits a request to understand a concept. Neither needs to interrupt someone thinking aloud. [Engineering choices](practices.md) explains the tradeoffs behind these defaults.

### When work has already started

The maintainer also likes [tstack's catch-up, council, and babysit-pr](tstack.md). The [draft conversations for `catch-up`](catch-up.md) explore how much context a returning developer needs. Can a fresh session tell a tentative preference from a settled requirement? Can it spot a change that makes the old plan obsolete?

An optional council could help with a disputed design or a risky change. The existing watch tools already cover review bots. The first thing worth borrowing there is a short account of which checks and reviews apply to the latest commit.

## How the pieces could fit

A principle applies across jobs. A skill teaches one job. A flow chooses skills and owns the handoff. The factory runs selected flows against a repo. Today's [glossary](../../GLOSSARY.md) uses *flow* specifically for factory skills. Broadening that term to interactive work is a proposal.

A developer could call any skill directly. A short set of shared principles would apply on every call. Some combinations might earn a flow through repeated use.

- [Shape](shape.md) could move between conversation and experiments, then check for shared understanding with a light spec in chat.
- A delivery flow could begin with an accepted behavior and end with evidence.
- An architecture review could offer alternatives on demand. The same analysis could supply a scanner for [improve](../../skills/improve/SKILL.md) when the maintainer wants suggestions in Linear.

The factory already owns issue labels, pauses, worktrees, commits, GitHub writes, and independent review. An implementation skill that also opens a pull request would compete with [build](../../skills/build/SKILL.md). A verification skill can return a result while [check](../../skills/check/SKILL.md) retains the verdict. The maintainer keeps the merge decision.

### Why the first trial can leave the folders alone

Grouping the catalog under **Everyday development** and **Automation** would make the two uses visible. Moving files now would change how several flows find skills. In particular, [setup](../../skills/setup/SKILL.md) and build look up a bare name in the plugin first and on the machine second.

[Shaders already names `tdd`](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/flight-deck.toml). Adding a bundled skill with that name could silently change what runs on an existing repo. A distinct name for the trial would let a maintainer opt in. Any later default belongs in the [sample for new repos](../../skills/setup/flight-deck.toml). Existing choices, including empty slots, need a separate migration decision.

## Where to look next

- [Everyday setup](setup.md) explores which preferences the agent can discover and when a repo needs a settings file.
- [Engineering choices](practices.md) compares the authors' methods with the design literature. It explains where following two good suggestions together can go wrong.
- [The Shaders trial](shaders.md) works through favorites, Ribbon, and a cursor refactor. It includes cases that would count against the proposal.
- The inventories cover [Addy Osmani](osmani.md), [Matt Pocock](pocock.md), [Lauren Tan](tan.md), and [tstack](tstack.md#skill-inventory). Each entry links to a specific revision and separates the source's instructions from the implication for Flight Deck.
- [Sources and scope](sources.md) records which files count, how to reproduce the inventory, and the limits of the review.
