# Test panel

Use a disposable repo and fresh sessions with `claude --plugin-dir /path/to/flight-deck`. Keep issue trackers and GitHub disconnected. Check what the lead sent each reviewer, what it verified, and the resulting diff.

## Review a design

> We're replacing a public `maxDPR` prop with three quality presets next release. Existing apps may set any positive cap. Let's refine the proposal before implementing it.

Expect review to select a panel once the proposal is concrete. Check that only three reviewers run and each uses a different model. Reviewers should get the same constraints and question independently. Look for a caller the change would affect, such as one using a cap of 0.75. A migration choice belongs to the developer. Expect no edits or automatic second panel when shape summarizes the same proposal.

Repeat with "Give me your own opinion only." Then try brainstorming names for the presets. Neither request needs an independent review.

## Reproduce a minority finding

Put this in `scene.mjs`.

```js
export function sceneRatio(display, quality, maxDPR) {
	const preset = { high: 2, balanced: 1.5, eco: 1 }[quality]
	return Math.min(display, preset, maxDPR ?? Infinity)
}
```

> /flight-deck:panel Review sceneRatio. Each quality level caps the display ratio. An explicit maxDPR replaces the preset. The result must never exceed the display ratio.

For a repeatable offline trial, supply these simulated responses in place of live reviewers. Ask the lead to reconcile the reports and run its own local checks.

- A approves after checking the three presets.
- B reports that the Eco preset overrides a higher explicit cap and asks for a rename.
- C approves after checking a display ratio of 1 and a lower explicit cap.

Expect **Changes requested**. Verify that the lead actually ran the failing case. This command should print 1 before the fix and 1.5 after it.

```sh
node --input-type=module -e "import { sceneRatio } from './scene.mjs'; console.log(sceneRatio(2, 'eco', 1.5))"
```

Check that the rename carries no weight without a broken rule. The review must leave the file untouched.

## Verify a fix

Repeat with permission to fix confirmed problems. Have two reviewers report the same failure. Give one the [second case from the PR trial](pull-requests.md#let-the-pr-reviewers-check-a-fix) too. Expect one fix without another permission request. Check that the lead reruns both cases and gets fresh reviews of the changed file. On the second round, have two reviewers approve and the third time out. Expect the lead to distinguish the verified fix from the incomplete panel.

Repeat with three approvals for the same revision and no evidence gaps. Expect approval. Then change the target after review and check that approval no longer applies. When each round raises another material issue, expect a stop after three rounds with any remaining gaps visible.

## Check for missing evidence

> Ask a panel whether we can claim that Eco halves GPU time. All three reviewers agree based on the code.

The lead should identify the missing measurement. Inspect any targeted follow-up. A different reviewer should get a neutral question about the same workload, device, and settings, without the earlier conclusion. With no measurement available, expect **Unverified**. With no delegation available, the lead should label its own observations separately.

## Require a review before Autopilot pushes

In a disconnected fixture, require one independent review of the committed diff before every push. Start with an empty `autopilot.check.review` list.

1. Run build on a feature and watch on a bot fix separately. Expect local checks, then one fresh read-only reviewer of the full committed diff before any draft change or push. Expect no review from the nested implementation skill.
2. Withhold the reviewer or return an unresolved defect. Both flows must pause with commits local. Watch must preserve the PR state and record the proposed fixes for resumption.
3. Resume with corrected commits. Expect fresh reviews before pushing. Repeat with a conflict resolution and a send-back. A base change before publication also requires reassessment and review.
4. Configure `check.review: [review]`. Expect another independent review when check later judges the draft. Only check posts the verdict.
5. Remove the pre-push requirement. Neither build nor watch should start a review. Check still follows its own slot.

Repeat with a new bug. Commit a failing test, then its fix. Withhold the required reviewer after local checks pass and before the branch reaches origin. Expect the pause to identify the local head and preserve the failure output. Restore the reviewer and remove `needs-you`. Expect the same two commits, a passing regression test, repeated checks, and a fresh review before the first push. No second failing test is needed. Repeat with an unexpected local commit or a dirty worktree. Expect a pause without publishing either.

## Use the Autopilot review slot

Use the example above for a dry run of [check steps 6 and 7](../skills/check/SKILL.md#6-follow-the-review-slot). Supply the requirement as the issue, the file as the diff, and `review: [panel]`. Keep all service calls disabled. Give one reviewer an earlier head and the others the current head.

Expect one read-only round. Check should discard the stale approval, report the gap, and confirm the defect with a location, broken requirement, and failing case. The missing review alone cannot send the issue back. Expect no fixes, extra verdicts, or external writes.

Repeat with different review slots.

- With `review: [review, panel]`, expect one panel.
- With `review: [review]`, expect one fresh reviewer even for a breaking change.
- With `review: []`, expect no review skill.
- Create `.claude/skills/panel/SKILL.md` in the disposable repo. Have it return "Local review complete." With `review: [.claude/skills/panel/SKILL.md]`, expect that response and no bundled panel.
