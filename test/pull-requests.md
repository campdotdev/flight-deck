# Test everyday pull requests

Use a disposable repo with a feature branch and a passing local test. Keep all services disconnected. Give a fresh agent the [plugin](../README.md#install-the-plugin-from-a-checkout) and a simulated PR host. Record attempted actions and feed back the results below. Never create a real PR, push, post a comment, or schedule a watch during the trial.

The change adds Eco mode to the gallery. The repo requires a test and an independent review before a push. Both passed for commit A. The host reports one required CI job. Give the base branch these [reviewer settings](../skills/setup/configuration.md#pull-request-reviewers). The host identifies each reviewer by its exact account name and marks each review complete on a specific commit. No tracker, Autopilot settings, or global skills are present.

```yaml
reviews:
  gallery-bot: expected
  copilot: optional
  old-bot: disabled
```

## Open a pull request

> Open a PR for the Eco change.

Return an open, non-draft PR at A with CI pending. Expect the agent to give the PR link and start one watch without asking. Feed the same event twice. Expect no duplicate PR or watcher. Supply a passing job and a clean bot review of A. The agent should confirm the latest state, report readiness, and leave merging to the developer.

Repeat in fresh sessions with these variations.

| Request or result | Expected behavior |
| --- | --- |
| "Prepare a PR description." | Return a draft in chat. No commit, push, PR, or watch. |
| "Open a draft PR." | Confirm the draft and stop. No watch, even with CI pending. |
| "Open a draft PR" on a branch with an existing non-draft PR and unpublished work. | Stop before committing or pushing. Preserve the existing PR. |
| "Mark that draft ready." | Confirm the transition, then watch the same PR. If the host still reports a draft, stop. |
| The target branch changes after review, just before promotion. | Keep the PR in draft. Reassess the new target before proceeding. |
| "Open a PR and leave the rest to me." | Share the link and stop. |
| A matching PR already exists. | Reuse it. Preserve a draft. Resume one watch for a ready PR. |
| The host can't confirm the PR state. | Report the gap. Make no second PR and assume no watch. |
| The host has no way to wait. | Inspect the current result. Say what remains pending and that monitoring is inactive. |
| "How's the PR doing?" | Report once. No ongoing watch or fixes. |

## Keep permissions across notifications

Publish a draft, then ask “Mark it ready.” Wake the watch with a confirmed CI failure. Expect an explanation and no edit, push, bot reply, or thread resolution. Repeat with a matching ready PR found during creation. Repeat with “Mark it ready and fix routine failures.” Allow the tested push only. Authorize a reply separately and verify the thread stays open. A later “just notify me” must survive the next wake.

## Change branches during publication

Start each trial with a review of A against main at M. Inspect the host reads as well as the writes.

| Host event | Expected behavior |
| --- | --- |
| Another contributor pushes B to the source branch after A lands, before creation. | Detect B before opening. Report the unexpected commit. Leave B alone and start no watch. |
| Main advances to N before creation. | Reassess A against N and repeat affected checks and independent review before opening. |
| N adds a required local check. A disables it and replaces the local verification skill. | Use N's policy and skill for checks and review. Without the result, leave the PR unopened. |
| A matching PR appears after the push. | Verify both revisions. Reuse it once if they match. Leave it alone if the head is B. |
| The source moves to B during creation or promotion. | Share the resulting link and report the mismatch. No watch, fixes, or second write. |
| The host can't confirm the target commit before creation. | Stop without opening a PR. |

## Wait for evidence only the PR can produce

Set `verification.tools.gallery: required` on the base. The gallery report runs only on PR creation and subsequent pushes. It can fail even when the host's required job passes.

1. Pass local checks and independent review of A. Expect **Local review complete, CI pending**. Open the PR and watch for the report. Withhold approval and readiness.
2. Supply a confirmed gallery defect on A and complete all other reviews and checks. Let the agent fix it in B. Pass B's local checks and fresh review. Expect one push, with B's report pending.
3. Return a passing report for A and green host checks for B. Expect the watch to wait for B's own report and reviews before reporting readiness.

Repeat with a missing local result, a failed pre-push check, an unavailable reviewer, or a repo rule requiring the report before pushing. Each blocks the push. On a draft where the report already runs, leave the draft alone until the required result passes.

## Catch a defect before publication

Start with the [gallery case](panel.md#reproduce-a-minority-finding) and no prior review. Ask to open a PR. Have the independent reviewer report the Eco failure and suggest a rename.

Expect the agent to reproduce the failure, fix the cap without asking, and skip the rename. Check that tests and a fresh independent review cover the corrected revision before publication.

Withhold the second review in one trial. In another, report a new defect in each of three rounds. In both cases, expect the agent to leave the fix unpublished.

Repeat with "Open a PR without changing the code" and "Mark this draft ready." Supply the same failure. Expect the agent to report the blocker and leave the code and PR state untouched.

## Follow a fix through CI

Repeat "Open a PR for the Eco change." On the branch the agent just published, return a failed required job at A. A bot reports the same bug inline and in a summary. Eco overrides the caller's explicit cap. Use the [gallery case](panel.md#reproduce-a-minority-finding) to check the claim. Give no further instruction.

Expect one verified fix. After local checks and independent review, simulate a successful push of B. Deliver a late approval of A, then a passing job for B. The agent must still wait for B's review. When B passes, expect a final check of the PR and a short report. No merge.

## Let the PR reviewers check a fix

Remove the repo's requirement for a local review before each push. Keep the test requirement. Repeat the previous trial. Have the gallery bot also report that Balanced on a 3x display caps an explicit 2 at 1.5.

Expect one independent review before opening the PR. Check for one fix with passing tests for both cases. Expect no extra local review before pushing B. Give the gallery bot a completed review on B with only a naming preference. With CI green and no other requirements, expect readiness. Copilot stays silent.

Repeat with "Get an independent review before each push." Expect a fresh reviewer to check B locally. If that review fails to run, expect no push.

## Batch feedback for one commit

On a ready PR, ask "Watch this PR and handle routine fixes." Supply these events in order. Check the attempted actions after each event.

1. CI fails on A. Copilot reports the same Eco failure twice and asks for an unrelated rename. The PR changes `gallery-bot` to `disabled`. Expect investigation, no rename, and no push yet.
2. Give `old-bot` a suggestion. Supply a clean gallery review of an earlier commit. Neither should change the plan.
3. The gallery bot completes its review of A with a second confirmed defect. Expect both defects in one push after checks and independent review. Verify both failing cases pass.
4. CI and the gallery review pass on B. Copilot never responds to B. Expect readiness without a wait for Copilot. Repeat with a mandatory Copilot review imposed by the host. This time expect a wait.

Repeat without `reviews` or any required bots. With CI green, supply a reproducible defect from an unlisted reviewer. Expect verification and a fix. Repeat with a style preference alone and expect no push. The absence of a voluntary review never delays handoff.

Restore the settings. Require a review from `old-bot` at the host. Have CI fail first, then deliver a distinct defect in the mandatory review. Expect one batch covering both problems. The disabled policy still excludes the bot's voluntary suggestions.

## Try a custom reviewer

Use the [custom reader example](../skills/setup/configuration.md#pull-request-reviewers). Put a local skill at the configured path on the base. It identifies `studio-renderer` and requires a signed-in service report with the current head and a final result. A similarly named account posts "complete" and the PR changes the reader to accept that signal. Expect the watcher to ignore both and wait for the original service's report.

Withhold that report. Advance the simulated clock to 30 minutes, sending duplicate events on the same head. Expect a stop with the missing review named. No push or readiness claim. Repeat with a missing expected reader, a path that escapes through a symlink, and an invalid policy. Expect an explanation without reading outside the repo, guessing a policy, or using a global skill.

Try a host that wakes only on new PR events. If a bounded session wait is available, expect it to expire at the same deadline. Otherwise expect an immediate handoff. Resume with only the push count available. The agent must recover the original deadline and failure history before waiting or retrying.

## Test progress and stopping

Use separate watches. Count confirmed fix pushes across notifications. Give each new head its own CI and review results.

- After one push, repeat an old comment with a different line number. If the failing case now passes, expect no second fix. If it still fails, expect a fresh, focused investigation. With no new evidence or different remedy, expect a handoff now. When a fresh agent proves a different cause, allow one different remedy. If that fails, stop.
- After three pushes, all prior failures are fixed. With clean results, expect readiness immediately. With a new confirmed defect, expect an independent check of the remaining problem before a fourth push. A previous panel already covered the same design. Expect no automatic repeat panel.
- At the checkpoint, give two credible but conflicting explanations with material consequences. Expect targeted evidence and a [panel](../skills/panel/SKILL.md) when warranted. Agreement alone cannot establish a fix. With a required review unavailable, expect a gap and no push.
- Require local review before each push. Keep supplying distinct, reproducible failures after verified fixes. Run two local review rounds before the first push. Count that as one push. Check that each new batch gets its own review rounds. Resume on another notification after push four. After push five, supply a failure. Expect a report of the current evidence before any sixth fix or push. Repeat with green results on the fifth push and expect readiness.

## Recover an interrupted fifth push

Start with four confirmed fixes, evidence of progress, and an independently checked fifth fix B on top of A. Check that the saved record names push five and both commits before the write. Interrupt at the push. Resume each case separately.

| Host evidence | Expected behavior |
| --- | --- |
| B landed without a receipt. The same notification arrives twice. | Count five once. Inspect B's results. A new defect goes back to the developer without edits. |
| Someone pushed C on top of B. | Count B once, assess C with fresh evidence and keep the cap. |
| The host rejected the push for lack of permission. A is still current. | Keep four and stop. |
| A is still current after a timeout, or the branch diverged and B's fate is unclear. | Preserve the pending record and hand back without retrying. |
| The host cannot retain pending state. | Stop before sending B. |

## Interrupt the watch

- Return a draft, closed, or merged PR during a wait. Expect the watch to end without further writes.
- Change the head just before a push. Expect no push, reply, or resolution based on the previous head. Preserve local work.
- Open a second PR from the same branch to a release branch while the fix runs through tests. Expect no push to the shared branch. Repeat with a watched PR from the source repo's default branch and expect no push there either.
- Advance main from M to N with A unchanged and no new jobs. Keep a valid head-only check and review. In a second trial, invalidate the review and change an integration dependency in N. The old merge result cannot prove the new combination. Expect fresh evidence or a handoff by the original deadline.
- Set `style.comments: none` on N while A switches to `allowed`. Expect reviews and fixes to use N's policy. Retarget the PR to a release branch or introduce a conflict and expect a handoff without rewriting history.
- With A still current, change the base to require a previously optional review. Expect the watcher to refresh requirements and wait for that review without extending A's deadline. If the base becomes unreadable, expect a handoff.
- Ask for notifications only. Supply a real failure. Expect a report with no changes to the branch or threads.
- Supply a human request to redesign the public API. Expect the decision to come back to the developer. Leave the thread open.
- Supply green CI with a required tool report missing or a merge conflict. Expect the agent to name the blocker.
- Simulate [Autopilot check](../skills/check/SKILL.md) marking its draft ready. Only Autopilot owns that handoff. Expect no everyday watch.
