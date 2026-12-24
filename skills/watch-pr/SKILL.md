---
name: watch-pr
description: Follow an everyday pull request through CI and review. Continue automatically when prepare-pr opens a non-draft PR or marks a draft ready. Also use when asked to watch a specific PR. A one-time status question needs only a read. Autopilot uses its own watch flow.
---

# Watch a pull request

Follow one PR until the developer can merge it or needs to act. Never merge, enable auto-merge, or change draft status. Keep [Autopilot watch](../watch/SKILL.md) separate.

## Establish the scope

Start from the handoff, PR link, or current branch. Confirm the repo, PR number, source and target branches, and current head. Continue only for a confirmed open, non-draft PR. Never take over an Autopilot PR.

Use the developer's request and the handoff to establish what you can do. Respect tighter limits from the developer and repo.

- **Monitor only.** Watching an existing PR, finding a match, or marking a draft ready grants monitoring only. Investigate and report problems read-only. Stop for permission if a fix is needed.
- **Fix and push.** Handle routine failures in scope when you opened a new non-draft PR on a branch you published for this task, or the developer separately authorized fixes and pushes. “Just notify me” always limits the watch to monitoring.
- **Reply or resolve.** Each requires separate authorization. Permission to fix code alone grants neither.

Reuse the same watch across notifications. Preserve permissions, base and head, deadline, confirmed fix count, pending push, and failing cases with outcomes in the host's resumable history. Never commit watch state. On resume, restore that history and [reconcile any pending push](#recover-a-push) before further work. If you can't recover the scope or count, report the gap and hand back the PR.

## Collect one batch per head

1. Read host and repo requirements. Use the base revision's `flight-deck.yaml` for [reviewer policies](../setup/configuration.md#pull-request-reviewers), verification settings, and local skills. If you can't read the base, report the gap and stop. A confirmed absence of settings is fine.
2. Inspect [tool findings](../verify/SKILL.md#account-for-tool-findings) even in passing jobs. Read human feedback and [collect bot findings](findings.md). Investigate reports as they arrive. Include optional and unlisted reviewers without waiting. Skip disabled feedback except for mandatory reviews.
3. Before pushing, wait for required checks, [required tools](../setup/configuration.md#tool-policies), mandatory automated reviews, and expected reviewers to finish on this head. A missing result just after a push proves nothing.

Allow up to 30 minutes from first observing this head, subject to shorter host or developer limits. Use a host watch that wakes on timeout or a permitted bounded session wait. Confirm the watch is active before claiming it is. If you can't wait or the deadline expires with results pending, report what's missing and stop before pushing or claiming readiness. Say when monitoring stops.

On each update, recheck the live PR. If either commit moves, repeat collection from step 1 and keep the push count.

- **New head.** Start a new deadline and require results for that commit. Retest earlier failures on the new work.
- **Only the base advanced.** Keep the original deadline. Reload the target's rules, reassess the diff and check mergeability. Keep results for the unchanged head when the host still accepts them and they still cover the change. Require fresh evidence for new requirements, invalidated reviews and affected integration checks that tested the old merge. If evidence is missing at the deadline, report the gap.
- **Different target branch or merge conflict.** Hand back the PR. Leave the branch history intact.

## Decide whether another fix will help

Use the same procedure as a local panel to [check each claim](../review/resolve-findings.md#check-each-claim) from the PR and CI. Follow the host and repo's approval requirements. The watch needs no fixed number of reviewers or unanimous vote.

Count only confirmed fix pushes by this watch. If a batch needs local review, the [three-round limit](../review/round.md#close-the-round) applies to that batch alone. Local reviews never change the push count. Apply these rules before editing.

- **Nothing to fix.** Check readiness immediately, including after push three or five.
- **Five fix pushes.** Report remaining failures. Never attempt a sixth fix in this watch.
- **A failure persists or returns.** Allow at most one different remedy for that failure. Stop if fixes undo each other or that remedy also fails.
- **Before pushes four and five.** Compare prior failing cases with the current results. Continue only if the previous push resolved a confirmed problem and the remaining causes have independent evidence. If the last push resolved nothing, hand back the evidence.

For a recurring failure or a batch beyond push three, ask a fresh agent to test the specific failures. For a [consequential](../../PRINCIPLES.md#verify-feedback) or disputed diagnosis, use a [panel](../panel/SKILL.md) instead. Give reviewers the requirement, exact revision, and failing cases. Keep the investigation read-only. If a panel already covered that question, investigate only what's still unexplained. Verify the evidence yourself. If you can't establish a cause independently, stop.

## Push one set of fixes

1. From a clean checkout of this head, [fix confirmed defects](../review/resolve-findings.md#fix-confirmed-defects) within the watch's permissions. Group related changes into commits and preserve published history.
2. Check for late feedback and apply the same evidence and progress rules. Follow the repo's order for local tests and pre-push checks. Run a local [review](../review/SKILL.md) of the final change only when the developer asks or the repo requires it. Otherwise, let CI and the PR reviewers reassess the next push.
3. Before each remote write, confirm the PR is still open, non-draft, and on the expected branches and commits. If either commit moved, preserve local work and reassess before acting. Immediately before pushing, check which open PRs the source branch would update. Stop if that list is uncertain or includes an unintended PR. Never force-push or push to the source repo's default branch.
4. Once local prerequisites pass, apply [Review before a push](../review/round.md#review-before-a-push) to checks that need publication. Record the pending push **before sending it** with its number, previous remote head and exact outgoing commit. If the host can't retain that record across interruptions, stop before pushing.
5. Push once and [verify the result](#recover-a-push). Confirm the fix and latest thread before any authorized reply or resolution. Resume collection on the new head, even after the fifth push.

## Recover a push

Use the same procedure after a push, a timeout, or an interruption. Read the live PR and branch history before retrying or counting another fix.

- **The outgoing commit landed.** If it is the head or an ancestor of the new head on this branch, count that numbered push exactly once, even without a receipt. Save the count and clear the pending record. Repeated notifications cannot increment it again.
- **The push definitely failed.** If the host confirms rejection and the old head is unchanged, clear the pending record without counting it. Stop on denied permission. Retry only after resolving the cause and repeating the pre-push checks.
- **Still uncertain.** An unchanged head alone cannot rule out a delayed write. Keep the record and hand back the PR without editing, retrying, or claiming another push is available.

## Hand back the PR

Recheck the live head, base, mandatory checks, required tool results, expected reviews, human approvals, unresolved findings, and merge conflicts before reporting readiness. If the PR becomes a draft, closes, or merges, end the watch immediately.

Stop when the PR is ready, a decision or permission is needed, or progress stalls. Release the watch. Lead with the link and outcome. Distinguish a pending human approval from readiness to merge. Mention fixes, remaining blockers, and the next decision. Credit a reviewer that caught a confirmed defect missed before the push. Skip routine updates while nothing changes.
