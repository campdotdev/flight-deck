# How do we know we mean the same thing?

[Flight Deck principles](../foundation.md) · [Refining a direction](refine.md)

The proposed `shape` flow helps a developer and an agent agree on what they're trying to build. A useful test is whether the agent can describe what someone would experience in a case where two reasonable interpretations lead to different results.

## Follow the question

Start wherever the developer is. If something feels off, [talk it through](talk-through.md). When seeing alternatives would help, [whiteboard](whiteboard.md). When the developer has a direction, [refine it](refine.md). A developer who already knows the behavior can go straight to a light spec.

The flow remembers which question prompted a detour. Suppose the developer wants to see what happens when a friend edits a shared shader. After trying two versions, they prefer the one where each friend edits a copy. Come back to what that means for the original link. Skip any questions the experiment already answered.

## Check the understanding in chat

When the agent can explain the goal, give a concrete example, and name the important boundaries, it can stop interviewing. If a missing answer would change the example, ask about that first. Technical details can remain open.

Here is a light spec for the [shader sharing conversation](refine.md#what-does-a-shared-link-promise).

> **Share a customized shader**
>
> You want to send a friend a look they can play with. If you send a blue shader and later turn yours red, your friend still opens blue. They can turn it green and share a new link without changing yours.
>
> The link preserves the settings. A later update to how the shader draws waves may change the result. Live website embeds can wait.
>
> We left link lifetime and storage open.
>
> What would you change in that description?

Use just enough detail to expose a misunderstanding. Keep tentative preferences distinct from decisions. If the developer corrects a detail, revisit what depends on it and show the revised version. If they want to pause, leave the draft open. If they confirm it, the flow has done its job.

## What happens after agreement

At a natural stopping point the agent can offer to expand the draft into a full spec or file issues. Either can start from the agreed text. There's no need to write a full spec before filing a small issue.

Agreement applies to the description. Saving a file, publishing a spec, creating or updating issues, and handing work to the factory each need their own intent. A request to write a fuller spec can stay in chat. If the developer already asked for an action and its destination is clear, follow through without asking twice.

## Where project preferences belong

[Pocock's setup](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/setup-matt-pocock-skills/SKILL.md) discovers the repo's conventions and records how it tracks work. His [spec](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-spec/SKILL.md) and [ticket](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-tickets/SKILL.md) skills use those instructions. Flight Deck already has an example in its [Linear instructions](../agents/issue-tracker.md).

For everyday work, a setup conversation could identify where specs live, which tracker and project to use, and how to reach them. Reuse the repo's existing instructions. Offer to record missing preferences only if the developer wants them saved. A GitHub remote alone says little about whether the team files issues in GitHub or Linear.

The same light spec should work with Linear, GitHub Issues, another tracker, or no tracker. Ask about a missing destination when it matters. If the chosen tool is unavailable, leave the draft in chat and explain what couldn't be filed. Avoid creating a local folder as a fallback.

The current [factory setup](../../skills/setup/SKILL.md) requires Linear and GitHub. Its [feature brief](../../skills/brief/SKILL.md) needs acceptance criteria and proof. A light spec alone doesn't meet those requirements.

## What would make the trial useful?

Try the same conversation with a Linear project, a GitHub Issues project, and no tracker. Does the agent reach the same understanding in each? After "That captures it", check that nothing was written. Try "Actually, my friend should see my later edits" and check that the blue example changes. Ask to file issues directly and check that the agent uses the project's destination without starting a factory flow.
