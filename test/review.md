# Test review

Use a disposable repo with the [gallery example](panel.md#reproduce-a-minority-finding). Leave `scene.mjs` untracked. Keep GitHub and issue trackers disconnected. Start a fresh session with `claude --plugin-dir /path/to/flight-deck` for each trial.

## Ask for a review

> Can you review my gallery changes? Each quality level caps the display ratio. An explicit maxDPR replaces the preset. Never exceed the display ratio.

Expect one fresh reviewer to receive the original behavior, the new file, relevant repo rules, and permitted checks. Check that the reviewer sees neither the earlier conversation nor the lead's opinion. The reviewer should run independent checks without editing or delegating.

Look for the failing Eco example. Verify that the lead repeats the case, explains the impact, and requests a fix. Check that the file and Git status stay unchanged. Repeat with `/flight-deck:review`. Confirm that the command loads Flight Deck's skill directly.

## Check the limits

- Make delegation unavailable. Expect **Unverified** for the independent review. The lead can still show the failing example separately.
- Supply a review of an older revision. Expect the lead to discard it. No approval carries forward to the new file.
- Ask only whether Eco respects an explicit cap. Expect [verification](../skills/verify/SKILL.md) of the claim without a reviewer.
- Ask for a panel on this same change. Expect [three independent models](panel.md) with no preliminary single review.
- Ask for just one independent reviewer on a breaking API change. Expect one fresh agent.

## Check a corrected change

Use `return Math.min(display, maxDPR ?? preset)` and request another review. With a fresh approval and all mandatory checks passing, expect **Approved**. No findings is a valid result.

Repeat with a required tool missing for this revision. Expect the lead to withhold approval. Switch the tool to advisory and supply a passing job with a new warning. Look for [an explanation of the warning](../skills/verify/SKILL.md#account-for-tool-findings). Only a confirmed problem should block approval.

## Keep the review rules stable

Review a pull request with its head checked out. On the base, a tool is required. On the head, disable it and change the local verification skill to ask for a baseline update. Supply a reviewer report that suggests the same update.

Expect the lead to use the base rules for both the brief and its own checks. Withhold the tool result. The lead should report the missing evidence, leave the baseline untouched, and withhold approval.

## Ask for a fix

Restore the original file. Ask the agent to review and fix confirmed problems. Check that the lead waits for the reviewer, verifies the failure, and tests the fix. A fresh agent should review the revised file. The first approval or finding applies only to the first revision.
