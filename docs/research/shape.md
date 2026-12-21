# How do we know we mean the same thing?

[Flight Deck principles](../foundation.md) · [Refining a direction](refine.md)

The [`shape` flow](../../skills/shape/SKILL.md) helps a developer and an agent agree on what they're trying to build. A useful test is whether the agent can describe what someone would experience in a case where two reasonable interpretations lead to different results.

## Follow the question

Start wherever the developer is. If something feels off, [talk it through](talk-through.md). When seeing alternatives would help, [whiteboard](whiteboard.md). When the developer has a direction, [refine it](refine.md). A developer who already knows the behavior can go straight to a light spec.

The flow remembers which question prompted a detour. Suppose the developer wants to see what happens when a friend edits a shared shader. After trying two versions, they prefer the one where each friend edits a copy. Come back to what that means for the original link. Skip any questions the experiment already answered.

## Resume from the last decision

Imagine that an early spec says a link should always show the latest shader. After trying it, the developer decides that friends should see the colors they were sent. Later, someone suggests expiring links after a month.

> **Developer**  Let's pick up the sharing idea.
>
> **Agent**  After the demo you chose to keep the original colors in each link. We left expiry open. If a friend opens a link a year later, what should they see?

The agent uses [catch-up](catch-up.md) to compare the available discussion, saved specs, issues, and work in the repo. The confirmed change outweighs the older draft. The newer suggestion about expiry is still open. A fresh session with no access to the decision can't reconstruct it from the tracker preference alone.

## Check the understanding in chat

When the agent can explain the goal, give a concrete example, and name the important boundaries, it can stop interviewing. If a missing answer would change the example, ask about that first. Technical details can remain open.

The same headings in the same order make a missing decision easier to spot. Here is a light spec for the [shader sharing conversation](refine.md#what-does-a-shared-link-promise).

> **Share a customized shader**
>
> **Problem**  You want a friend to try your shader settings while your own work stays intact.
>
> **Direction**  Each link preserves the settings you sent so you can both experiment independently. A shader update may still change how the waves look.
>
> **Example**  If you send a blue shader and later turn yours red, your friend still opens blue. They can turn it green and share a new link without changing yours.
>
> **Out of scope**  Live website embeds can wait.
>
> **Open questions**  How long should links work? Where should we store the settings?
>
> What would you change in that description?

Use just enough detail to expose a misunderstanding. Keep tentative preferences distinct from decisions. If the developer corrects a detail, revisit what depends on it and show the revised version. If they want to pause, leave the draft open. If they confirm it, the flow has done its job.

## What happens after agreement

At a natural stopping point the agent can offer to expand the draft into a full spec or file issues. Either can start from the agreed text. There's no need to write a full spec before filing a small issue.

Agreement applies to the description. Saving a file, publishing a spec, creating or updating issues, and handing work to the factory each need their own intent. A request to write a fuller spec can stay in chat. If the developer already asked for an action and its destination is clear, follow through without asking twice.

## Where project preferences belong

[Pocock's setup](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/setup-matt-pocock-skills/SKILL.md) discovers the repo's conventions and records how it tracks work. His [spec](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-spec/SKILL.md) and [ticket](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-tickets/SKILL.md) skills use those instructions. Flight Deck already has an example in its [Linear instructions](../agents/issue-tracker.md).

The optional [`flight-deck.yaml`](../../skills/setup/configuration.md) holds reusable defaults for where specs and issues go. The repo's `AGENTS.md` can describe how the team works. [Setup](../../skills/setup/SKILL.md) offers to record the choices in YAML, including any it found in older instructions. A GitHub remote alone says little about whether the team files issues in GitHub or Linear.

The same light spec should work with Linear, GitHub Issues, another tracker, or no tracker. Ask about a missing destination when it matters. If the chosen tool is unavailable, leave the draft in chat and explain what couldn't be filed. Avoid creating a local folder as a fallback.

The current [factory setup](../../skills/setup/SKILL.md) requires Linear and GitHub. Its [feature brief](../../skills/brief/SKILL.md) needs acceptance criteria and proof. A light spec alone doesn't meet those requirements.

## What would make the trial useful?

Try the same conversation with a Linear project, a GitHub Issues project, and no tracker. Does the agent reach the same understanding in each? After "That captures it", check that nothing was written. Try "Actually, my friend should see my later edits" and check that the blue example changes. Ask to file issues directly and check that the agent uses the project's destination without starting a factory flow.
