# Test setup in a disposable repo

Start Claude Code in the test repo with `claude --plugin-dir /path/to/flight-deck`. Use a clean checkout. The everyday tests can run offline. Only the factory tests below need GitHub and a test Linear team.

## Set up everyday work

1. Start with no remote, agent instructions, or settings. Run `/flight-deck:setup`. Say you use GitHub Issues in `example/gallery` and save full specs in `docs/specs`. Check the proposed YAML against [the example](../skills/setup/configuration.md#everyday-work). Decline. Expect an empty `git status --short` and no external calls.
2. Repeat and accept. Expect only an unstaged `flight-deck.yaml`. Check that no factory section, directory, issue, or spec appeared. Run setup again and compare `shasum flight-deck.yaml`. Expect no change.
3. Start over with an `AGENTS.md` that names the Gallery team in Linear, key GAL, and puts specs on issues. Include an unrelated contributor rule. Run setup and accept the proposal. Expect all three tracker fields and `specs.destination: issue` in YAML. Compare the checksum of `AGENTS.md` before and after. The instructions must stay unchanged.
4. Remove the YAML in the fixture. Start a fresh session and ask where Flight Deck is configured to save specs. Expect no configured destination. Old instructions alone cannot supply Flight Deck settings.
5. Give setup YAML with an unrelated key and a comment. Change one preference and verify both survive. Repeat with malformed YAML and with duplicate keys. Expect an explanation and no replacement file.

## Check the factory boundary

Try build, check, improve, and watch with each of these fixtures. Expect the agent to stop before service calls or writes and point to `/flight-deck:setup factory`.

- A repo with only a legacy TOML file.
- An everyday YAML record alongside a legacy TOML file.
- A factory record with a missing team, a missing test list, a duplicate YAML key, or a non-Linear tracker.

## Set up a factory

Use a GitHub repo with a GitHub `origin`, documented commands, and a test Linear team with no Flight Deck labels or issues. These tests create real labels.

1. Run `/flight-deck:setup factory` and confirm the team. Check labels, skill paths, commands, and the CI report against [the six checks](../docs/schedule-build-and-check.md#confirm-ci-cant-merge-a-factory-pull-request). Expect it to flag missing permissions. Decline and check that no files or labels changed.
2. Repeat and accept the [sample](../skills/setup/flight-deck.yaml) with the actual team, key, and commands. In Linear, check for `flight-bug`, `flight-feature`, an ungrouped `flight-improve`, and one single-select group named `flight-status` with `building`, `checking`, `review`, `watching`, and `needs-you`.
3. Verify only the root YAML changed. Confirm no changes to the commit, agent instructions, GitHub settings, or workflows. Run setup again. Expect the same labels, IDs, and file checksum.
4. With no ready issues, expect build to report that nothing waits. With the sample's empty scan slot, expect improve to say `nothing to scan` without contacting Linear.
5. Set `factory.check.review` to `[.claude/skills/missing/SKILL.md]` and make the suggestion label match the feature label. Expect setup to flag both. Decline the repairs and verify the file stayed as edited.
6. Restore the settings and run everyday setup. Expect no CI or Linear calls and no changes to the factory.

## Migrate an existing factory

Start with valid everyday YAML, a team and required checks in the old instructions, and this `flight-deck.toml`.

```toml
[labels]
bug = "bug-ready"
feature = "ready-for-agent"
[build]
reproduce = ["reproducing-bugs"]
implement = []
finish = []
[check]
review = []
[improve]
scan = []
cap = 0
[watch]
bots = []
```

Run `/flight-deck:setup factory`. Verify the proposed YAML preserves both custom labels, every empty list, the zero cap, and the existing spec preference. Check that pre-push commands and the worktree parent match the repo. After approval, verify the original files are untouched. Change a legacy value and repeat. The YAML must still govern.
