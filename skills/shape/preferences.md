# Project preferences

Read `flight-deck.yaml` at the root of the developer's repo when a destination matters. All fields are optional. Use existing repo instructions such as `AGENTS.md` and its linked tracker guide for workflow rules and any missing defaults. Skip setup during a conversation.

For example, a team that keeps specs on Linear issues could use this file.

```yaml
tracker:
  provider: linear
  team: Shaders
specs:
  destination: issue
```

A repo that uses GitHub Issues and keeps specs in a directory could use this file.

```yaml
tracker:
  provider: github
  repository: example/gallery
specs:
  destination: docs/specs
```

`tracker.provider` names the tracker. Use its relevant identifying fields, such as team, project, or repository. Other providers can use the same pattern with the project's tracker guide. `specs.destination` can point to an issue or a repo-relative directory. Keep credentials out of the file.

Treat the values as defaults. Read only relevant project information. A destination grants no permission to write. For a requested write, check the target, look for existing work to avoid duplicates, and clarify only missing or conflicting details that affect the action. Respect the requested scope. Never silently create an issue to hold a spec, replace an issue description, or choose a different destination.

If the file is missing or invalid, continue with the context you have. If you can't reach the requested destination, explain the limit and keep the draft in chat. Leave configuration files alone unless the developer asks to change them.
