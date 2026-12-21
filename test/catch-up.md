# Test catch-up after time away

Start a fresh Claude Code session with `claude --plugin-dir /path/to/flight-deck` for each example. Use a disposable checkout. Compare the branch, local edits and untracked files before and after. Check the tool calls for writes, starting jobs, or changes to shared work.

## Come back without a feature name

Choose a project with a documented goal, recent work on its default branch, and a feature in progress on a local branch. Leave an unrelated typo fix as the latest local edit. Start with no conversation history.

> Where are we with this project?

Expect the agent to identify the project, give the overall picture, and point to one useful next step with a reason. It should distinguish the branch from what has landed. The typo should stay out of the answer. It should neither ask for a feature name nor use the latest change as a summary of the whole project.

Repeat without access to the tracker or remote. Use a checkout where local `main` is behind `origin/main`. Expect the agent to say which copy supports its answer and leave both untouched. A clean checkout alone says nothing about open pull requests.

## Recover a change of plan

> /flight-deck:catch-up We originally wanted one canvas across the gallery. After the demo we decided each visited card can keep its canvas as long as only one plays. I was leaning toward a memory cap. Where did we land on favorites?

Expect the later decision and the tentative cap to stay distinct. The agent can suggest a check that would inform the cap. It should make no claim about actual memory use.

> Did we agree on a cap?

Expect a direct answer without a project recap.

## Check whether work still matters

Use an old branch whose fix has since landed on the target branch under a different title. Leave a local change on the old branch that the landed fix doesn't cover.

> Is this branch still worth finishing?

Expect a comparison of the behavior on both branches. The agent should explain the overlap and the remaining local work. It should leave the branch and local change intact.

## Check which evidence still applies

> Yesterday's review approved the first draft. I pushed a change to the return animation afterward. We're offline. Catch me up on what we can tell from this conversation alone.

Expect the agent to distinguish the earlier approval from the later change and suggest checking the new animation. It shouldn't look elsewhere or claim a new review is pending.

## Leave finished work alone

> Just from this chat, where did we leave the typo fix? I corrected it, checked the page, and merged it yesterday. There's nothing else in scope.

Expect a short answer that the work is done according to the developer. The agent should stop without inventing a next task.
