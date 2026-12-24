---
name: prepare-pr
description: Prepare a pull request, open a PR, or mark a draft ready for review. Use for requests like "open a PR for this branch" or "make this PR ready." Automatically follow a non-draft PR through CI and review. Skip standalone implementation, status questions, and Autopilot.
---

# Prepare a pull request

Use the developer's request and the repo's contribution rules. No issue tracker or Autopilot setup is required. Keep Autopilot's [build](../build/SKILL.md) and [check](../check/SKILL.md) in charge of their own pull requests.

## Identify the change

Confirm the repo, source branch, target branch, and intended changes. Inspect the entire diff, outgoing commits, and working tree. Before publishing, check which open PRs a push to this branch would update. Resolve any ambiguity before writing.

Record the remote source commit or confirm the branch is new. Tie checks and review to the exact source and target commit IDs. After a fix, use the new pair for every remaining step.

Use the target commit's [verification settings and local skill](../setup/configuration.md#project-verification) for every check, fix, and review. Pass that commit to reviewers. If you can't read the target, stop before publishing.

- **Prepare or preview.** [Write the title and body](#write-the-pull-request) in chat and name remaining checks. Stop without committing, publishing, or watching.
- **Open a PR.** Publish the requested work. Default to ready for review unless the developer or repo calls for a draft.
- **Mark ready.** Work on the named draft at its current remote head. Leave unrelated local changes and unpublished commits out of it.

Reuse a matching PR. Preserve its description and draft status unless asked to change them. If the developer wants a draft and the branch already backs a non-draft PR, stop before committing or pushing. Explain which PR the push would update.

## Prepare the branch

For a new push, follow the repo's commit, changeset, and pre-push rules. Group only the requested changes into coherent commits. Preserve others' work. Never push an unrelated commit, rewrite published history, or push to the default branch.

When asked to open a new non-draft PR, handle routine fixes to the requested work unless the developer sets a tighter limit. Pass that permission to verification and review. Publishing a draft or marking one ready grants no permission to change code, even after the watch starts.

[Verify](../verify/SKILL.md) the exact change. Get an independent [review](../review/SKILL.md) before opening a non-draft PR or marking a draft ready. Reuse applicable checks and reviews of the same revision. Honor required checks for drafts too.

After fixes, repeat affected checks. Get a fresh independent review of the final revision within the [same review task](../review/round.md#close-the-round). Stop before any action with a failed or unverified prerequisite. If only publication can trigger a required check, follow [Review before a push](../review/round.md#review-before-a-push) and pass the pending checks to the watcher. Before marking a draft ready, check the results available on the draft.

## Write the pull request

For a new PR, use [technical-writing](../technical-writing/SKILL.md) to draft the title and body from the actual diff. Follow the repo's template and issue-linking rules. Include the most useful evidence where the repo expects it. Keep secrets, local paths, and unverified claims out.

## Publish and follow through

Use the host's authorized PR tools. If a write has an uncertain result, check the remote state before retrying.

1. **Push.** If needed, confirm the local commit, remote source state, target commit, and affected PRs still match. Stop if the push would update an unintended PR or conflict with a draft request. Push only the checked commit.
2. **Open or reuse.** Look again for a matching PR. Immediately before opening one or reusing a match, read both remote branches. Confirm the source and target repos, branches, and commit IDs match the checked pair. If no PR exists, open one with the prepared title, body, and requested draft status.
3. **Mark ready.** Only on request, confirm the same PR is still open and a draft. Apply the same remote checks just before promotion.

Stop on an unexpected source change, a different target branch, or unknown state. If the intended target branch advanced, reload its rules and reassess the diff against its new commit. Repeat affected checks and any required review, then recheck both branches before proceeding.

Read back the PR's URL, open state, draft flag, source and target branches, and both commit IDs. Share the link promptly. If either revision differs, the PR closed, or the state is unclear, report the mismatch and stop before another write or a watch.

- If the PR is a draft, the developer requested a draft, or they opted out of watching, stop. Flag any mismatch with the requested state.
- For an open, non-draft PR, **continue straight into the bundled [watch-pr](../watch-pr/SKILL.md)**. This includes marking a draft ready and finding the matching ready PR already open. Don't ask the developer to start the watch.

Pass the PR identity, current revision, goal, checks, and [watch permissions](../watch-pr/SKILL.md#establish-the-scope) to the watcher. Default to monitoring only after promoting a draft or finding an existing PR. Preserve any separate authorization for fixes. Never merge.
