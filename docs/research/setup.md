# One place for Flight Deck settings

[Flight Deck principles](../foundation.md) · [Configuration](../../skills/setup/configuration.md) · [Setup](../../skills/setup/SKILL.md)

The maintainer wants a predictable place to find every Flight Deck setting. The repo's `flight-deck.yaml` holds the tracker, spec destination, and any factory settings. Contributor instructions still describe how people work together. A spec stays in chat until someone asks to save it.

## What setup can learn from an existing repo

At the revision we studied, the [Shaders instructions](https://github.com/campdotdev/shaders/blob/f931edcffffda1b47c5341adfda3a3079cd72391/AGENTS.md#L13-L18) said where specs belonged. The [tracker guide](https://github.com/campdotdev/shaders/blob/f931edcffffda1b47c5341adfda3a3079cd72391/docs/agents/issue-tracker.md#L1-L5) explained how to file them. The [old factory record](https://github.com/campdotdev/shaders/blob/f931edcffffda1b47c5341adfda3a3079cd72391/flight-deck.toml) named the skills for automation.

[Pocock's setup](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/setup-matt-pocock-skills/SKILL.md) checks existing conventions before asking questions. Flight Deck can borrow that discovery step. For Shaders, the agent could propose the following settings without asking the maintainer to repeat the team name.

```yaml
tracker:
  provider: linear
  team: Shaders
  key: SHA
specs:
  destination: issue
```

Setup shows the proposal before writing. After approval, other skills read the YAML. They have no need to reconstruct settings from a mix of documents. A setting identifies the destination. The developer still decides whether to publish.

## When a repo has no tracker

A GitHub remote tells the agent where the code lives. The developer might use Linear, GitHub Issues, another tracker, or none. Conversation and a [light spec](shape.md#check-the-understanding-in-chat) work in all four cases. The developer can leave preferences open.

## When the repo runs a factory

The factory needs Linear, GitHub, commands, and skill choices. A separate setup request adds the `factory` section to the same YAML file. The migration preserves custom labels, ordered skill lists, and intentionally empty slots. An everyday setup never enables factory runs.

[Setup trials](../../test/setup.md) cover migration, repeat runs, and repos without a factory.
