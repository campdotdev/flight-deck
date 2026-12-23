---
name: watch-pr
description: Follow an everyday pull request through CI and review. Continue automatically when prepare-pr opens a non-draft PR or marks a draft ready. Also use when asked to watch a specific PR. A one-time status question needs only a read. Autopilot uses its own watch flow.
---

# Watch a pull request

Follow one PR until the developer can merge it or needs to act. Never merge, enable auto-merge, or change draft status. Keep [Autopilot watch](../watch/SKILL.md) separate.

## Establish the scope

Start from the handoff, PR link, or current branch. Confirm the repo, PR number, source and target branches, and current head. Continue only for a confirmed open, non-draft PR. Never take over an Autopilot PR.

When you open a non-draft PR or mark it ready, handle routine failures on the branch you published for this task. Respect the developer's limits and repo rules. On other branches, fix and push only when authorized. A request to watch alone permits monitoring. For "just notify me," report problems without editing, pushing, replying, or resolving threads.

Reuse the host's existing watch for this PR. Carry the head, deadline, confirmed fix pushes, and failing cases with their outcomes across notifications. On resume, recover this history before acting. If you can't, report the gap and hand back the PR.

## Collect one batch per head

1. Read host and repo requirements. Use the base revision's `flight-deck.yaml` for [reviewer policies](../setup/configuration.md#pull-request-reviewers), verification settings, and local skills. If you can't read the base, report the gap and stop. A confirmed absence of settings is fine.
2. Inspect [tool findings](../verify/SKILL.md#account-for-tool-findings) even in passing jobs. Read human feedback and [collect bot findings](findings.md). Investigate reports as they arrive. Include optional and unlisted reviewers without waiting. Skip disabled feedback except for mandatory reviews.
3. Before pushing, wait for required checks, mandatory automated reviews, and expected reviewers to finish on this head. A missing result just after a push proves nothing. Once results are in, group reports by cause across CI, reviews, and earlier attempts. Keep distinct failing cases.

Allow up to 30 minutes from first observing this head, subject to shorter host or developer limits. Use a host watch that wakes on timeout or a permitted bounded session wait. Confirm the watch is active before claiming it is. If you can't wait or the deadline expires with results pending, report what's missing and stop before pushing or claiming readiness. Say when monitoring stops.

On each update, recheck the live PR. If the base or head moves, discard stale results and repeat collection from step 1 with the current diff, policies, readers, and merge requirements. Keep the push count. Only a new head gets a new deadline.

## Decide whether another fix will help

[Verify](../verify/SKILL.md) each claim on the current head. Dismiss false positives with evidence. Leave preferences, product choices, and architectural decisions to the developer. A severity label or a vote alone cannot establish a defect.

Count only confirmed fix pushes by this watch. Each batch gets its own [local review](../review/round.md#close-the-round). Local review rounds neither consume nor reset the push limit. Apply these rules before editing.

- **Nothing to fix.** Check readiness immediately, including after push three or five.
- **Five fix pushes.** Report remaining failures. Never attempt a sixth fix in this watch.
- **A failure persists or returns.** Rerun the original case. Independently investigate why the fix failed. Retry once only if new evidence supports a different remedy. Stop if fixes undo each other or that remedy also fails.
- **Before pushes four and five.** Compare prior failing cases with the current results. Continue only if the previous push resolved a confirmed problem and the remaining causes have independent evidence. If the last push resolved nothing, hand back the evidence.

For a recurring failure or a batch beyond push three, ask a fresh agent to test the specific failures read-only. Give it the requirement, exact revision, and reproducible cases. Verify the evidence yourself. Use [panel](../panel/SKILL.md) for a [consequential or disputed diagnosis](../../PRINCIPLES.md#verify-feedback). The push count alone never calls for a panel. If a panel already covered that question, investigate only what's still unexplained. If you can't establish a cause independently, stop.

## Push one set of fixes

1. For authorized, in-scope defects, [implement](../implement/SKILL.md) the smallest corrections from a clean checkout of this head. Repeat the failing cases. Group related changes into commits and preserve published history.
2. Recheck for new feedback. Apply the same evidence and progress rules to any late findings. Follow the repo's order for pre-push checks and independent [review](../review/SKILL.md) of the final change. Never weaken a required check.
3. Before each remote write, confirm the PR is still open, non-draft, and on the expected branches and revision. If someone else pushed, preserve local work and reassess before acting. Never force-push.
4. Once local checks and review pass, push the batch once. Verify the remote head before counting the push. If the result is uncertain, reconcile it before any retry. Reply to or resolve bot threads only when authorized and after confirming the fix and latest thread. Resume the same watch on the new head, even after the fifth push.

## Hand back the PR

Recheck the live head, base, mandatory checks, expected reviews, human approvals, unresolved findings, and merge conflicts before reporting readiness. If the PR becomes a draft, closes, or merges, end the watch immediately.

Stop when the PR is ready, a decision or permission is needed, or progress stalls. Release the watch. Lead with the link and outcome. Distinguish a pending human approval from readiness to merge. Mention fixes, remaining blockers, and the next decision. Credit a reviewer that caught a confirmed defect missed before the push. Skip routine updates while nothing changes.
