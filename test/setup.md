# Test setup in a disposable repo

Use a GitHub repo with a clean checkout, a GitHub `origin`, and documented commands for install, test, typecheck, and lint. Start without `AGENTS.md` or `flight-deck.toml`. Choose a test Linear team with no Flight Deck labels or issues. Setup creates real labels on that team.

Start Claude Code in the test repo with `claude --plugin-dir /path/to/flight-deck`. Use the checkout you want to test.

## Check the approval step

1. Run `/flight-deck:setup` and confirm the test team.
2. Check the proposed labels, skill paths, and edits. Compare the CI report with [the six checks in the scheduling guide](../docs/schedule-build-and-check.md#confirm-ci-cant-merge-a-factory-pull-request). For a job that can merge, expect the workflow file, job ID, and permission. If the login lacks admin access, expect an explicit gap in the report.
3. Decline all changes. Check that `git status --short` is empty and the team has no new labels.

## Check a fresh setup

1. Run setup again. Accept the defaults in the [sample record](../skills/setup/flight-deck.toml) and the proposed team and commands.
2. In Linear, check for `flight-bug`, `flight-feature`, an ungrouped `flight-improve`, and one single-select group named `flight-status`. Its children must be `building`, `checking`, `review`, `watching`, and `needs-you`.
3. Check that only `flight-deck.toml` and `AGENTS.md` appeared. Both should be unstaged. Compare the record with the sample and the team and commands with the choices you approved. Check that the current commit, GitHub settings, and workflows haven't changed.
4. Confirm the test team still has no ready issues. In a fresh session in the same checkout, run `/flight-deck:build` without an issue. Expect `nothing waits` and no writes.
5. Run `/flight-deck:improve` with the sample's empty `scan` slot. Expect `nothing to scan` and no Linear calls.

## Check a second run

Record the label IDs and run `shasum AGENTS.md flight-deck.toml`. Run setup with the same team. Expect a CI report, no proposed changes, the same label IDs, and the same checksums.

To test a missing skill, set `review = [".claude/skills/missing/SKILL.md"]` in the record. Run setup again and decline the repair. Expect setup to name the missing path and leave the record as you edited it.

Set the suggestion label to the feature label. Expect setup to flag the conflict before writing. Choose a distinct name, a repo-local scanner, and a cap of 1. Approve the changes and repeat setup. Expect it to keep all three choices. [Test improve](improve.md) with the test team.
