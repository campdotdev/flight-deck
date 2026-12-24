---
name: catch-up
description: Recover context and recommend where to pick up work. Use for "Where are we with this project?", "Where did we leave off?", "What changed while I was away?", or questions about a past decision or whether work still matters. Skip for unrelated factual questions or an explicit request to implement a change.
---

# Catch up

Help someone return to work even if they've forgotten what to ask about. Answer directly without announcing the skill. Keep the catch-up read-only. A request for direction alone leaves files, branches, issues, reviews, and jobs untouched.

## Find the scope

**The whole project.** Start with the current workspace. Read its overview and recent activity to recover the goal. Compare what's on the default branch with work in progress, including local edits. Look for other active efforts and blockers in the project's tracker and open pull requests when available. Group related changes by what they accomplish. The latest commit or conversation may cover only one part of the project.

**A specific topic.** Follow the named feature, issue, branch, or decision. For "Where did we leave off?" use the work already in view. For "What changed since then?" start at the point the developer named. Respect any limit on which sources to use.

If the project is clear, start there without asking for a feature name. If several projects fit and the context doesn't distinguish them, ask one short question. Stay within the project and use only relevant, available history. Use [project preferences](../setup/configuration.md) to locate the project's tracker or saved specs.

## Check what still holds

When a project decision affects the next step, read the [shared principle](../../PRINCIPLES.md). Report discrepancies without editing the records.

Read just enough to resolve the important claims. A conversation or issue can explain intent. Check for later corrections. Keep a preference separate from a decision, and a proposal separate from what exists in the code.

Before recommending more work, check whether the problem still exists or someone already solved it. Compare behavior, even when titles differ. Look for unfinished work that remains unique to a branch. Check which revision a review or test run covered before relying on it.

When sources disagree, explain the difference that matters. If the local default branch and the last known remote copy differ, check the live branch when available. Otherwise say which copy supports your conclusion. A local checkout can't establish live review status.

If evidence is missing, give the useful part of the answer and name the limit. Never claim to remember a conversation you can't access.

## Give them a place to start

Lead with where things stand in plain language. For a project, give the overall picture first, then a few lines about the work that matters now. Include a past decision or its reason when it changes the next move. Link to the most useful evidence.

Leave out commit counts, hashes, and branch names unless they help the developer act or distinguish conflicting sources. Skip incidental edits unless the suggested next step could put them at risk.

Recommend one concrete next step and say why it comes first. Flag anything that genuinely needs the developer's judgment. Distinguish a suggestion from an outstanding obligation. If the work is done or the developer only asked what was decided, a direct answer can be enough.

Stop after the update. If they also asked you to continue, follow that request separately within its scope.
