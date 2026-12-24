---
name: review
description: Get an independent review of a change, diff, pull request, or concrete design. Use for requests like "review my changes" or "what did we miss in this PR?" For proof of a specific claim alone, use verify. For an explicit multi-model review, use panel.
---

# Review the work

You lead the review. A fresh agent examines the work independently. You check the findings and give the developer one answer. If you're already the assigned reviewer, follow your brief and return your findings without delegating.

## Choose the reviewers

- For an ordinary review, use **one fresh agent**. It can use the same model in a new context.
- For a requested panel or a [consequential change](../../PRINCIPLES.md#verify-feedback), use [panel](../panel/SKILL.md) for the whole review. Skip the single review.
- Honor a request for one independent reviewer even on consequential work. For quick advice or your own opinion alone, answer directly. Respect requests to skip review.
- Under Autopilot, follow the [repo's pre-push requirement](round.md#review-before-an-autopilot-push) for build or watch. For [check](../check/SKILL.md#6-follow-the-review-slot), use only its configured slot. `review` uses one fresh agent and `panel` uses three.

For a single reviewer, follow [Run a review round](round.md). If delegation fails, report the independent review as **Unverified**. Keep your own observations separate.
