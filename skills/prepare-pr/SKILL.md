---
name: prepare-pr
description: Prepare a pull request, open a PR, or mark a draft ready for review. Use for requests like "open a PR for this branch" or "make this PR ready." Automatically follow a non-draft PR through CI and review. Skip standalone implementation, status questions, and Autopilot.
---

# Prepare a pull request

Use the developer's request and the repo's contribution rules. No issue tracker or Autopilot setup is required. Keep Autopilot's [build](../build/SKILL.md) and [check](../check/SKILL.md) in charge of their own pull requests.

## Identify the change

Confirm the repo, source branch, target branch, and intended changes. Inspect the entire diff, outgoing commits, and working tree. Before publishing, check which open PRs a push to this branch would update. Resolve any ambiguity before writing.

- **Prepare or preview.** [Write the title and body](#write-the-pull-request) in chat and name remaining checks. Stop without committing, publishing, or watching.
- **Open a PR.** Publish the requested work. Default to ready for review unless the developer or repo calls for a draft.
- **Mark ready.** Work on the named draft at its current remote head. Leave unrelated local changes and unpublished commits out of it.

Reuse a matching PR. Preserve its description and draft status unless asked to change them. If the developer wants a draft and the branch already backs a non-draft PR, stop before committing or pushing. Explain which PR the push would update.

## Prepare the branch

For a new push, follow the repo's commit, changeset, and pre-push rules. Group only the requested changes into coherent commits. Preserve others' work. Never push an unrelated commit, rewrite published history, or push to the default branch.

When asked to open a new non-draft PR, handle routine fixes to the requested work unless the developer sets a tighter limit. Pass that permission to verification and review. A request to publish a draft or mark an existing draft ready gives no permission to edit the code.

[Verify](../verify/SKILL.md) the exact change. Get an independent [review](../review/SKILL.md) before opening a non-draft PR or marking a draft ready. Reuse applicable checks and reviews of the same revision. Honor required checks for drafts too.

After fixes, repeat affected checks. Get a fresh independent review of the final revision within the [same review task](../review/round.md#close-the-round). If a prerequisite fails or remains unverified, stop before the action it blocks and explain why. Leave CI-only checks to the PR.

## Write the pull request

For a new PR, write the title and body from the actual diff. Explain why the change matters, what someone can do now, and any known limits. Follow the repo's template and issue-linking rules. Include the most useful evidence where the repo expects it. Keep secrets, local paths, and unverified claims out.

## Publish and follow through

Use the host's authorized PR tools. If a write has an uncertain result, check the remote state before retrying.

1. Before pushing, recheck the branch and affected PRs. Stop if the push would update an unintended PR or conflict with a draft request. Push only the intended work.
2. When asked to open a PR, check again for a match. If none exists, open one with the prepared title, body, and requested draft status.
3. When asked to mark a draft ready, confirm it's still open and a draft against the intended base branch. If the base or head commit moved, reassess the diff and repeat affected checks and review before promotion.

Read back the PR's URL, open state, draft flag, base, and head commit. Share the link promptly. If the PR is closed, the state is unknown, or the target changed unexpectedly, report what happened and stop.

- If the PR is a draft, the developer requested a draft, or they opted out of watching, stop. Flag any mismatch with the requested state.
- For an open, non-draft PR, **continue straight into the bundled [watch-pr](../watch-pr/SKILL.md)**. This includes marking a draft ready and finding the matching ready PR already open. Don't ask the developer to start the watch.

Pass the PR identity, current revision, original goal, checks, and any limits on fixes to the watcher. Never merge.
