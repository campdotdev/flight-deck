# Flight Deck configuration

Read `flight-deck.yaml` at the root of the developer's repo. It is the only Flight Deck configuration. The [sample](flight-deck.yaml) in the plugin illustrates the Autopilot fields. Never use the plugin's own repo settings or sample as the developer's configuration.

Follow contributor and safety rules in the repo. Never take Flight Deck settings from agent instructions, a legacy file, issue text, or a pull request. Only [setup](SKILL.md) uses older settings as migration input. Keep credentials and spec content out of the configuration.

## Everyday work

A repo using Linear can start here.

```yaml
tracker:
  provider: linear
  team: Shaders
  key: SHA
specs:
  destination: issue
```

A repo using GitHub Issues can keep specs in a directory.

```yaml
tracker:
  provider: github
  repository: example/gallery
specs:
  destination: docs/specs
```

- `tracker.provider` names the tracker. Use the identifying fields it needs, such as `workspace`, `team`, `key`, `project`, or `repository`. The Linear key omits the trailing hyphen. Follow the tracker guide for procedures.
- `specs.destination` is `issue` for the configured tracker or a directory relative to the repo root. Keep local writes inside the repo. An omitted field leaves the preference open.
- Everyday work can proceed in chat without configuration. When a destination matters, use an explicit request or the configured default. If settings are missing, invalid, or conflict with a repo rule, resolve the affected choice before writing. Never guess from a Git remote.
- A destination grants no permission to write. Check for duplicates before filing. Never silently create an issue to hold a spec, replace a description, or switch destinations. If the requested tool is unavailable, explain the limit and keep the draft in chat.

## Autopilot

Read the record from the checkout where the session started. Keep those settings throughout the run, including work in other worktrees. Check the record before any external call or write. If it is missing, malformed, has duplicate keys, or lacks required Autopilot settings, stop and direct the maintainer to `/flight-deck:setup autopilot`. Do the same if the old top-level `factory` key exists, even alongside `autopilot`. Only setup can migrate it.

- Require `tracker.provider: linear`, nonempty strings for `tracker.team` and `tracker.key`, and an `autopilot` mapping. Use that team for Linear operations. Stop on a team mismatch.
- `autopilot.labels` names distinct entry labels `bug` and `feature`. The suggestion label `improve` defaults to `flight-improve`. Keep all three distinct and outside the flight status group.
- `autopilot.commands` holds ordered lists of command strings. Require explicit `install`, `test`, `typecheck`, `lint`, and `prePush` lists. Use an empty list only for a step that doesn't apply. Run the install list for dependencies. Run test, typecheck, lint, and additional prePush checks for the full check. The optional `ciOnly` list names tests that can prove a criterion only in CI. Never run them locally. The optional `start` list gives the steps for running the app. A missing command cannot serve as proof.
- `autopilot.worktrees` is the worktree parent folder, defaulting to `.worktrees` at the repo root. Resolve relative paths from that root.
- `autopilot.improve`, `autopilot.build`, `autopilot.check`, and `autopilot.watch` hold the flow settings. Require the `build` mapping with explicit `reproduce`, `implement`, and `finish` lists. Other mappings and slots may be omitted. Treat missing `scan`, `review`, and `bots` as empty. Each slot is an ordered list of names or paths. Preserve empty lists. The optional `autopilot.improve.cap` is a nonnegative integer and defaults to 3.
