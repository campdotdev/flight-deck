---
name: verify
description: Verify a software change or claim with direct evidence. Use when asked to check whether something works, reproduce a reported result, compare performance, or confirm behavior during implementation or review. Leave a standalone verification read-only unless the developer also asks for fixes.
---

# Verify the outcome

Start with the claim the developer cares about. What would someone do, what should happen, and what observation would prove it wrong? Use the agreed example, issue, or existing contract. Ask only if a missing expectation changes what you would test.

## Respect the task

- **Direct request.** Investigate, report the evidence, and stop. Leave code, tests, baselines, settings, and external records untouched. A later request to verify earlier work doesn't renew permission to edit.
- **Independent review.** Check the exact revision yourself. Return reproducible findings and gaps to the lead. Leave fixes and the verdict to the caller.
- **Implementation or requested fixes.** Decide how to prove the outcome before editing. Follow the [shared principles](../../PRINCIPLES.md) when fixing confirmed problems within scope. Rerun the failing example and repeat affected checks on the final change.

Follow the caller's tighter limits throughout. Under Autopilot, use its configured commands, required proof, and reporting rules. Leave CI-only checks to CI. Never start a flow from verification.

## Choose the checks

Read the repo's guidance, relevant scripts, and tests. Check the root `flight-deck.yaml` for [project verification settings](../setup/configuration.md#project-verification). Read the local skill if configured. Use the caller's trusted revision for both files, even when the proposed change is checked out. Apply `verification.tools` even without a local skill. Confirm you are exercising the right version and environment. No setup is required.

Cover the original outcome and the repo's mandatory checks for this task. Trace the change to nearby callers, state transitions, and failure paths. Pick additional checks for risks that could change the result. Reuse applicable evidence only when it covers the same work and conditions. Independent reviewers run their own checks.

| Claim | Useful evidence |
| --- | --- |
| A bug is fixed | Reproduce the original symptom before the fix and repeat the same steps afterward. Confirm the first run failed for the reported reason. |
| A feature works | Exercise the public interface with a concrete example. Check the resulting state and relevant side effects. Include a case that should behave differently. |
| A refactor preserves behavior | Compare the same inputs and observable outputs before and after. Check a boundary a caller depends on. |
| A visual or interaction change works | Inspect the rendered result. Replay the interaction or compare frames when a still image could miss the failure. Leave aesthetic judgment to the developer. |
| Performance improved | Measure the same workload, device, settings, and environment on both revisions. Repeat noisy measurements. Report the metric, units, and any limits on the comparison. |

## Run and inspect

Use an isolated fixture, temporary output, or a disposable copy when a check would change the workspace. Avoid live side effects. Stop only processes you started and remove only your own scratch data. Keep evidence you intend to share available outside the repo. Exclude secrets and private data.

Capture and inspect the evidence as you go. For motion, watch the recording. For a visual comparison, inspect both images. Never refresh a baseline merely to turn a failure into a pass. Update a visual baseline only when the change is intentional and the task permits it.

When a check is blocked, investigate the cause and try a safe alternative that tests the same claim. Continue with other checks. If the alternative proves less, state exactly what it establishes. A smaller canvas can confirm a resolution change. Only a measurement can establish lower GPU time.

Before finishing, ask what could still be broken if every check passed. Investigate material gaps within scope. When a project procedure drifts, verify the replacement against the current repo and [keep the local skill current](../setup/verification.md#maintain-the-skill) within the task's permissions.

## Account for tool findings

Follow the [tool policies](../setup/configuration.md#tool-policies). For each applicable, enabled tool, run the documented check or inspect the CI report for this revision. Inspect findings even when the job succeeds. A job that only publishes warnings can pass while its report shows a regression.

Use a change report or compare the same check on the base and the current work. Separate existing findings from new or worsened ones. If the comparison is unavailable, say so. Distinguish a tool failure from a product failure. Report missing evidence even for an advisory tool.

Investigate each new or worsened finding against the code. Group duplicates by cause. Give each group a short reason and an outcome.

- **Fix** confirmed problems in scope during implementation and rerun the check. In a read-only review, recommend the fix.
- **Dismiss** a false positive or deliberate tradeoff with evidence.
- **Defer** a minor concern outside scope. Explain why it can wait.
- **Escalate** a consequential decision to the developer. Show what could break.

Never silence a warning or weaken a required check to obtain a pass. Deferring or dismissing a finding cannot turn a failing required result into a pass. Leave edits, issue creation, and approval to the caller's rules.

## Report the result

Lead with the answer. Follow [Show the change](../../PRINCIPLES.md#show-the-change). Give the observation that supports each material conclusion and enough detail to repeat a failure. Group routine passes. Use separate outcomes when the evidence differs.

| Outcome | When to use it |
| --- | --- |
| Verified | Direct evidence supports this claim under the stated conditions. |
| Failed | Observed behavior contradicts the expectation. Show expected and actual results. |
| Unverified | Evidence is missing, stale, blocked, or inconclusive. Name the smallest remaining check. |
| Needs judgment | The result is available to inspect and the developer needs to judge it. Show the example and name the choice. |

Limit gaps to the requested outcome, applicable tools, and mandatory checks. Report a failed or skipped mandatory check even if the feature worked. Avoid claiming success for the whole task while a requested outcome lacks proof.

> The animation resumes on the same frame. I couldn't measure GPU time on this machine, so the performance improvement remains unverified.
