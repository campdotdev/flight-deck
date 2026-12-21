# What should setup ask?

[Flight Deck principles](../foundation.md) · [Project preferences](../../skills/shape/preferences.md) · [Current factory setup](../../skills/setup/SKILL.md)

Everyday setup helps the agent find existing work and know where to put a spec or issue when the developer asks. A repo that already answers those questions may need no changes.

## When the repo already has an answer

> **Developer**  Set up Flight Deck for everyday work in Shaders.
>
> **Agent**  Shaders already tells me to use the Shaders team in Linear for issues and specs. I can use those instructions as they are. Nothing needs to change.

The [Shaders instructions](https://github.com/campdotdev/shaders/blob/f931edcffffda1b47c5341adfda3a3079cd72391/AGENTS.md#L13-L18) say where specs belong. The [tracker guide](https://github.com/campdotdev/shaders/blob/f931edcffffda1b47c5341adfda3a3079cd72391/docs/agents/issue-tracker.md#L1-L5) adds that a spec becomes an issue. The [factory record](https://github.com/campdotdev/shaders/blob/f931edcffffda1b47c5341adfda3a3079cd72391/flight-deck.toml) names the skills for automated work. It can stay as it is.

The repo tells the agent which tracker to use. Whether the current session can reach it is a separate question. If the developer asks to check access, the agent can test that with a read.

## When one preference is missing

Flight Deck's own [tracker guide](../agents/issue-tracker.md) identifies the Linear team and explains how to publish an issue. A developer might still want to keep full specs somewhere else.

> **Developer**  Help me set up Flight Deck here.
>
> **Agent**  This repo tracks issues on the Flight Deck team in Linear. When you want to keep a full spec, where should it go?
>
> **Developer**  Keep it with the issue in Linear.
>
> **Agent**  I can save that preference in `flight-deck.yaml`. The team is already in the repo instructions. Here's the only setting I'd add.

```yaml
specs:
  destination: issue
```

The developer can approve the edit or keep the answer in this conversation. Publishing a spec still takes a request.

## When the repo is new

> **Developer**  I'm just trying this out. I haven't decided how to track issues yet.
>
> **Agent**  We can keep everything in chat. You can choose a tracker when you have something to file.

A GitHub remote tells the agent where the code lives. The developer might use Linear, GitHub Issues, another tracker, or none. Conversation and a [light spec](shape.md#check-the-understanding-in-chat) should work in all four cases.

## When the sources disagree

Suppose `flight-deck.yaml` points to GitHub Issues and the repo's instructions name Linear. Show both sources and ask which is current. Preserve both files until the developer chooses a correction. If the developer wants to keep talking, the conflict can wait until a destination matters.

## What belongs in setup

[Pocock's setup](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/setup-matt-pocock-skills/SKILL.md) checks existing conventions before asking about the tracker, triage labels, and domain docs. I'd borrow that order and limit the first pass to preferences that [shape](../../skills/shape/SKILL.md) and [catch-up](../../skills/catch-up/SKILL.md) use today.

| Source | What the agent can learn |
| --- | --- |
| `AGENTS.md`, `CLAUDE.md`, and linked guides | The team's workflow, constraints, and any destinations it already documents. |
| Optional `flight-deck.yaml` | Defaults for the tracker, team or repo, and spec destination. Keep credentials out. |
| `flight-deck.toml` | The factory's existing label and skill choices. Everyday setup leaves them alone. |

The existing setup command checks GitHub access, reviews CI, and proposes Linear labels. I'd reserve those steps for an explicit request for factory automation.

## What would make the trial useful?

Try a documented repo, a repo with one missing preference, and an empty repo with no connected tools. Repeat after accepting one change. Check that the agent skips settled questions, preserves unrelated settings and comments, and makes no second edit. Try conflicting destinations and an unreadable YAML file. The agent should explain the problem without replacing the file or contacting the wrong tracker.
