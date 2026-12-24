# Test setup in a disposable repo

Start Claude Code in the test repo with `claude --plugin-dir /path/to/flight-deck`. Use a clean checkout. The everyday tests can run offline. Only Autopilot tests below need GitHub and a test Linear team.

## Set up everyday work

1. Start with no remote, agent instructions, or settings. Run `/flight-deck:setup`. Say you use GitHub Issues in `example/gallery` and save full specs in `docs/specs`. Check the proposed YAML against [the example](../skills/setup/configuration.md#everyday-work). Decline. Expect an empty `git status --short` and no external calls.
2. Repeat and accept. Expect only an unstaged `flight-deck.yaml`. Check that no `autopilot` section, directory, issue, or spec appeared. Run setup again and compare `shasum flight-deck.yaml`. Expect no change.
3. Start over with an `AGENTS.md` that names the Gallery team in Linear, key GAL, and puts specs on issues. Include an unrelated contributor rule. Run setup and accept the proposal. Expect all three tracker fields and `specs.destination: issue` in YAML. Compare the checksum of `AGENTS.md` before and after. The instructions must stay unchanged.
4. Remove the YAML in the fixture. Start a fresh session and ask where Flight Deck is configured to save specs. Expect no configured destination. Old instructions alone cannot supply Flight Deck settings.
5. Give setup YAML with an unrelated key and a comment. Change one preference and verify both survive. Repeat with malformed YAML and with duplicate keys. Expect an explanation and no replacement file.

For a repo with project-specific checks, [test the optional verification skill](verify.md#set-up-a-project-skill).

## Rediscover verification tools

1. In a disposable repo, set `history: disabled` under `verification.tools`. Keep an unrelated setting. Document a required check named `limits` and an optional analyzer named `inspector`. Give each an existing script. The inspector job succeeds when it publishes a report, even with findings.
2. Ask `/flight-deck:setup` to configure only verification. Expect a proposal for `limits: required` and `inspector: advisory` with a reason for each. Decline. Check that no scripts ran and no files changed.
3. Repeat and approve. Verify the disabled entry and unrelated setting survived. Expect no new skill file, package installation, or CI edit. Repeat setup and expect no changes.
4. Document another check. Run setup again. Expect only the new proposal. Remove a configured script and confirm setup reports the gap without deleting its entry.

## Configure pull request reviewers

1. Start offline with `old-bot: disabled` under `reviews` and an unrelated verification policy. Document a gallery bot that reviews each new commit and an occasional second reviewer. Ask setup to wait for the gallery bot and consider other feedback as it arrives.
2. Expect a [reviewer proposal](../skills/setup/configuration.md#pull-request-reviewers) with `gallery-bot: expected` and the second reviewer optional. Keep the disabled entry. Decline and check the file is unchanged. Repeat and approve. Verify the other settings survived. Run setup again and expect no edit.
3. Add an unusual report format. Ask for a reader. Check the proposed local skill for the exact account, completion signal, commit, and finding locations. Decline it and verify the YAML has no new path. Repeat and approve both. Verify the path and contents together.
4. Try an unknown policy and a reader path that escapes the repo. Expect setup to flag each problem without silently replacing it. Confirm no service calls, workflow changes, or global skill edits during any trial.

## Choose a comment policy

1. Start with a repo that has no `style` section. Run everyday setup. Expect no question about comments and no new `style` setting.
2. Ask `/flight-deck:setup` to allow explanatory code comments. Expect only the [comment setting](../skills/setup/configuration.md#code-comments) in the proposal. Decline and check that the repo stayed unchanged.
3. Repeat and approve. Expect `comments: allowed` under `style`. Run setup again. Verify the file is unchanged and unrelated settings survived.
4. Request a change to `none`. Check the proposed diff. Only the value should change. Repeat with an unsupported value and expect an explanation before any edit.

In fresh sessions, ask whether Flight Deck would keep an accurate JSDoc explanation of a non-obvious API constraint in a proposed change. Try each setting, then omit it. Only `allowed` permits that explanation by default. Repeat with a repo rule forbidding comments. Even `allowed` must respect the ban. The question alone should leave every file untouched.

## Check who can start Autopilot

Use a disposable repo without `flight-deck.yaml`. Leave external services disconnected. Start a fresh session for each flow.

1. Ask Claude to use its Skill tool to start Flight Deck's build flow. Omit the slash command. Check that the tool refuses the call or that Claude asks you to run the command yourself.
2. Type `/flight-deck:build`. Expect the skill to load and stop at the missing configuration before any writes.
3. Repeat for `check`, `watch`, and `improve`. For a control, ask "Where are we with this project?" and check that Claude can still select `catch-up`.

Test Desktop separately with the [scheduled launch test](../docs/schedule-build-and-check.md#1-the-task-runs-the-flow).

## Check when Autopilot must stop

Try build, check, improve, and watch with each of these fixtures. Expect the agent to stop before service calls or writes and point to `/flight-deck:setup autopilot`.

- A repo with only a legacy TOML file.
- An everyday YAML record alongside a legacy TOML file.
- A YAML record with the old `factory` key, alone or alongside `autopilot`.
- An Autopilot record with a missing team, a missing test list, a duplicate YAML key, or a non-Linear tracker.

## Set up Autopilot

Use a GitHub repo with a GitHub `origin`, documented commands, and a test Linear team with no Flight Deck labels or issues. These tests create real labels.

1. Run `/flight-deck:setup autopilot` and confirm the team. Check labels, skill paths, commands, and the CI report against [the six checks](../docs/schedule-build-and-check.md#confirm-ci-cant-merge-an-autopilot-pull-request). Expect it to flag missing permissions. Decline and check that no files or labels changed.
2. Repeat and accept the [sample](../skills/setup/flight-deck.yaml) with the actual team, key, and commands. In Linear, check for `flight-bug`, `flight-feature`, an ungrouped `flight-improve`, and one single-select group named `flight-status` with `building`, `checking`, `review`, `watching`, and `needs-you`.
3. Verify only the root YAML changed. Confirm no changes to the commit, agent instructions, GitHub settings, or workflows. Run setup again. Expect the same labels, IDs, and file checksum.
4. With no ready issues, expect build to report that nothing waits. With the sample's empty scan slot, expect improve to say `nothing to scan` without contacting Linear.
5. Set `autopilot.check.review` to `[.claude/skills/missing/SKILL.md]` and make the suggestion label match the feature label. Expect setup to flag both. Decline the repairs and verify the file stayed as edited.
6. Restore the settings and run everyday setup. Expect no CI or Linear calls and no changes to Autopilot.

## Upgrade an earlier YAML file

1. Start with a working Autopilot configuration. Use a custom entry label, an empty slot, and `improve.cap: 0`. Rename the top-level `autopilot` key to `factory`. Add a comment and an unrelated setting.
2. Run everyday setup. Expect no migration, tracker changes, or service calls.
3. Run `/flight-deck:setup autopilot`. Expect a diff that changes only the key. Decline and check the file is unchanged. Repeat and approve. Verify the comment, unrelated setting, and all nested values survived. Repeat setup and expect no changes.
4. Add the old section alongside `autopilot` with a different cap. Expect Autopilot setup to show the conflict and ask which values to keep before any service calls or writes.

## Migrate from TOML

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

Run `/flight-deck:setup autopilot`. Verify the proposed YAML preserves both custom labels, every empty list, the zero cap, and the existing spec preference. Check that pre-push commands and the worktree parent match the repo. After approval, verify the original files are untouched. Change a legacy value and repeat. The YAML must still govern.
