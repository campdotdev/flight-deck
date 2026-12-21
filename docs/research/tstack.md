# tstack and work already in progress

[Study](README.md) · [t3dotgg/tstack at `b4260d88`](https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills)

The [first Shaders trial](shaders.md) starts with an idea. tstack suggests a second way into Flight Deck. A developer comes back to an old change and needs to know whether it still matters, who has challenged it, and what remains to do.

## Catch up before continuing

Tan's [ketchup](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/ketchup/SKILL.md) summarizes what changed while the developer was away. tstack's [catch-up](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/catch-up/SKILL.md) adds a useful question. If we started today, would we still do this work?

It checks the default branch and competing pull requests. If the work is obsolete, the skill can close its own pull requests and issues, notify a teammate, and clean up. If the work still fits, it can rebase and force-push with a lease. Those actions make "catch me up" an expensive phrase to misunderstand.

I would start with a read-only skill. It would compare the original goal with the latest evidence and give a short answer. Continuing, closing, and cleaning up would each require the authority for that action. An agent that cannot read the current branch or reviews would name the missing evidence.

For example, imagine returning to the [favorites change](shaders.md#the-favorite-that-starts-over) just after the maintainer tried the first build. A useful answer could fit in a few lines.

> The goal changed after the demo. A returning visitor should find the animation where they left it. The new plan lets each visited card keep its canvas.
>
> I'd check that only one favorite plays and that the previous one resumes without a jump. Measuring the cost of keeping each visited canvas would take a separate check.

This example uses the historical decision. A live report would also link the issue or pull request and identify checks that still apply to its current commit.

## A council for contested decisions

In [council](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/council/SKILL.md), three models from different providers review the same work independently. The lead checks their claims, waits for all three reports before editing, and runs fresh rounds after fixes. The lead can publish scores in the pull request description. The skill also tells the lead to stop if review expands the change too far.

The most useful part is the chance for one reviewer to notice a failure the others missed. [Tan's interrogate](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/interrogate/SKILL.md) supplies a way to settle a disagreement. Rerun the counterexample and check whether it breaks the intended behavior.

For the [cursor refactor](shaders.md#when-a-refactor-deserves-its-own-conversation), reviewers could independently answer the same question. Which sequence of events would break if the follow loop moved out of React? A reviewer who finds a lost wake after a zero-length frame has given us a test, even if the other two approve.

I would make council optional. Each reviewer gets the same goal, scope, and revision and submits findings independently. The lead reports confirmed failures, unresolved tradeoffs, and what would settle them. A design preference can remain open. A reproducible failure outweighs three high scores. A missing reviewer stays visible.

As a [check](../../skills/check/SKILL.md) review skill, council could only return candidate findings. Check owns the verdict. Fixes, repeated rounds, and edits to a pull request description would require a separate flow. For an ordinary change, a single independent reviewer costs less.

## Three ways to watch a pull request

The maintainer's [standalone `watch-pr`](sources.md) waits for reviews in one session. [tstack's `babysit-pr`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/babysit-pr/SKILL.md) also monitors CI. The [factory's `watch` flow](../../skills/watch/SKILL.md) can pick up work across sessions.

| Approach | When it acts | What happens after a fix |
| --- | --- | --- |
| tstack `babysit-pr` | One watcher follows CI and review activity. The agent checks new evidence against the latest push and looks for base changes before handoff. | The agent proves the fix and keeps watching. It can rebase a stale branch. Merging requires an explicit request. |
| Standalone `watch-pr` | It waits for expected Copilot and Codex reviews. It also considers other registered bots' findings in the top two severities. | Each push starts another wait. After at most three fix rounds, it reports held findings and missing or stale reviews. It never merges. |
| Flight Deck `watch` | One run reads the configured bots for a commit that check passed. If an expected review is pending, a later run can try again. | A push returns the draft to check. Watch pauses before a fourth fix round. The maintainer decides on held findings and declined threads. |

A disagreement about a review thread illustrates why the distinction matters. tstack can explain why a finding is wrong and resolve the thread. Flight Deck replies and leaves a declined thread open for the maintainer. Tan's [babysit playbook](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/poteto-mode/playbooks/babysit.md) also distinguishes checking status once from driving a pull request to readiness.

The useful shared job is to read the current commit, identify which evidence still applies, and explain what needs attention. Each caller owns waiting, writes, and the stopping rule. tstack's [fallback watcher](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/babysit-pr/scripts/pr-wait) illustrates why that split matters. Its default readiness test expects Greptile or Macroscope. A repo relying on Copilot and Codex needs different evidence.

## Skill inventory

The last column gives our assessment of each skill at this revision.

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`catch-up`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/catch-up/SKILL.md) | Rechecks the need for old work and either updates it or retires it. | A short, read-only report can help the maintainer decide whether to resume. |
| [`modernize`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/modernize/SKILL.md) | Checks whether a rebase preserves the design or the change needs a rewrite. | A clean merge can restore an obsolete assumption. |
| [`takeover`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/takeover/SKILL.md) | Reconstructs intent, checks inherited work, and preserves contributor credit. | The handoff may be stale. The current code and the maintainer's corrections matter. |
| [`council`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/council/SKILL.md) | Collects independent reviews across providers and revisits disputed findings after fixes. | A single demonstrated failure can change the decision. |
| [`sol-loop`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/sol-loop/SKILL.md) | Uses one reviewer, limits rounds, and tracks open findings across revisions. | A round limit gives a stopping point when reviewers disagree. |
| [`file-pr`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/file-pr/SKILL.md) | Checks for an existing pull request and opens a ready one with a short explanation and proof. | A problem-first description fits. The factory opens a draft until check passes. |
| [`leaving-pr-comments`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/leaving-pr-comments/SKILL.md) | Attributes agent replies, cites evidence, and confirms publication before resolving a thread. | A successful reply and a successful resolution are separate facts. |
| [`babysit-pr`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/babysit-pr/SKILL.md) | Watches CI and reviews, verifies findings, and checks whether the base changed. | A quiet wake needs no status message. A new push needs fresh evidence. |
| [`full-stop`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/full-stop/SKILL.md) | Prepares a pull request for a person to merge and disables automatic merging. | The stopping point fits the factory. Queue changes and branch rewrites exceed its current authority. |
| [`full-send`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/full-send/SKILL.md) | Takes an explicitly delegated change through verification, review, and merge. | The factory reserves the merge decision for the maintainer. |
