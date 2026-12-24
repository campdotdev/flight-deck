---
name: setup
description: Set up Flight Deck preferences, verification tools, and pull request reviewers in flight-deck.yaml. Use /flight-deck:setup autopilot for optional automation. Show proposed edits and Linear labels before writing.
argument-hint: "[autopilot]"
disable-model-invocation: true
---

# Set up Flight Deck

Use the developer's repo root. A plain `/flight-deck:setup` configures everyday work. Only an explicit Autopilot request such as `/flight-deck:setup autopilot` adds automation, checks CI, or touches Linear labels. Everyday setup works offline without a Git remote, tracker, or existing files.

Limit writes to approved changes to `flight-deck.yaml`, explicitly chosen local skills for verification or reading reviews, and, for Autopilot setup, approved Linear labels. Leave contributor instructions and legacy files alone. Leave edits unstaged. Never switch branches, commit, push, change GitHub, start a flow, or create a scheduled task. Inspect commands and skills without running them.

## 1. Check the repo

Read [the configuration guide](configuration.md) and the root `flight-deck.yaml` if present. Inspect existing repo instructions, linked guides, and project files for evidence of conventions. A Git host alone doesn't identify a tracker. Never read credentials into a proposal.

Preserve existing settings, comments, custom names, skill order, empty lists, and unrelated keys. Never replace malformed YAML or duplicate keys with defaults. Show the problem and agree on a repair first. Treat old settings as migration evidence only. If an applicable contributor rule conflicts with a setting, explain the conflict before changing it.

### Migrate earlier settings

Only migrate automation settings during `/flight-deck:setup autopilot`. Check the root YAML first.

- If it contains both `factory` and `autopilot`, stop before service calls or writes. Show the differences and ask the maintainer which settings to keep. Never combine them by default.
- If it contains only the old `factory` section for automation, propose renaming that key to `autopilot`. Keep the contents intact, including custom labels, empty slots, and a zero cap. Check those settings in step 3 and show any repairs separately.
- If either section exists, ignore leftover TOML.

If neither section exists and the repo has `flight-deck.toml`, map the old `labels`, `improve`, `build`, `check`, and `watch` tables under `autopilot`. Propose the team, key, commands, and worktree parent from the old instructions. Show any unmapped options or conflicting values before writing.

Autopilot flows read only YAML. Warn that old installs may still read TOML. Have the maintainer review obsolete files and duplicated instructions separately. Never remove shared contributor rules.

## 2. Set everyday preferences

For a request about specific settings, cover only those settings. Propose a [code comment policy](configuration.md#code-comments) only when requested. Preserve existing choices and leave an omitted setting out of routine setup.

For general setup, identify the tracker and the team, project, or repo it uses. Ask about missing choices one at a time. Ask where full specs belong, on an issue or in a repo directory, if still unknown. The maintainer can leave a choice open. Keep light specs in chat.

Include all chosen destinations in the YAML proposal even when a guide already mentions them. Show inferred values for review without repeating settled questions. If the developer wants no defaults, leave the repo alone.

For general setup or a verification request, [check existing guidance and discover project tools](verification.md). Only propose a new skill when it adds a useful procedure and the developer wants one.

For general setup or a request about [pull request reviewers](configuration.md#pull-request-reviewers), check repo guidance, workflow files, local skills, and any review examples the developer provides. Keep everyday discovery offline. Skip this step when there's no evidence of review bots and no request to configure them.

- Identify each reviewer's account and how to tell it finished on a particular commit. Propose `optional` by default. Recommend `expected` when the developer wants to wait and the reviewer reliably reports on each push. Flag missing evidence and keep existing choices, including `disabled`.
- For unusual reports, offer a local reader only if needed. Check the [reader path](configuration.md#pull-request-reviewers) before reading it. Reuse an existing skill or, on request, draft one in the repo's skill layout. Describe only identity, completion, and how to read findings. Keep the YAML and any new skill in the same proposal.
- Explain which reviews would delay handoff. Leave `verification.tools`, `autopilot.watch.bots`, and the review services themselves alone when configuring only reviewers.

For everyday setup, skip step 3. If either automation section exists, preserve it and its tracker and team. Direct changes to those settings to `/flight-deck:setup autopilot` so the agent can verify the team and labels.

## 3. Configure Autopilot only on request

### Confirm access and the team

Autopilot requires Linear and GitHub. If the configured tracker differs, explain the constraint and preserve it. Never switch trackers to enable automation without an explicit decision.

1. Check the Git root and `git remote get-url origin`. Use origin's host, owner, and repo for every GitHub read. Omit credentials from output.
2. Check `gh auth status --hostname <host>` and call `list_teams` on the Linear MCP server. If the checkout, GitHub origin, login, or Linear connection is missing, stop before any Autopilot write.
3. Confirm the chosen team with `get_team`. Verify its UUID and record its name and key in `tracker.team` and `tracker.key`. Never guess between matches.

### Check CI without changing it

Read **Confirm CI can't merge an Autopilot pull request** in `${CLAUDE_PLUGIN_ROOT}/docs/schedule-build-and-check.md`. Work through all six steps using only reads. Treat each change the guide describes as a recommendation for the maintainer. Check the current default branch on origin, since the checkout can be behind. Flag local workflow changes separately.

- Check the Actions defaults and follow the triggers for `flight-deck/` branches and their pull requests through called workflows. For each job that can approve, merge, or queue, report the workflow file, job ID, and effective permission or credential. Say whether an approval would count under the rules on the default branch.
- Check the default branch's rules, bypasses, and who can update or queue after approval. Include jobs a branch could add. Check access to secrets, environments, and self-hosted runners. Never request or print secret values.
- Report each failure and each check you couldn't verify, including missing admin access. A missing workflow or a denied read doesn't prove CI is safe. If anything fails or remains unknown, tell the maintainer to keep the tasks manual. Continue with the local setup.

### Match the Linear labels

Call `list_issue_labels` with `team` set to the confirmed UUID, `includeGroups: true`, and `includeArchived: true`. Follow every cursor. If the read fails, stop before any write. Compare names, group membership, and selection mode.

- Use the repo record's two entry labels when present. Otherwise propose `flight-bug` and `flight-feature`. Offer to reuse existing labels such as `ready-for-agent`. Explain that build can take issues already carrying those labels. Use two distinct labels outside `flight-status`. Create only the names the maintainer chooses.
- Use `improve` in `autopilot.labels` for the suggestion label, or propose `flight-improve`. Keep it ungrouped so it can stay on the issue when the maintainer adds the feature label. Never use either entry label, `flight-bug`, `flight-feature`, `flight-status`, or a flight status for suggestions. Flag any overlap by name or ID. Never propose reusing a suggestion label for entry.
- Find the single-select group `flight-status` and its children `building`, `checking`, `review`, `watching`, and `needs-you`. Propose only the missing group and children.
- Leave existing labels alone. If a name is archived, ambiguous, or the wrong kind, report the conflict. Do the same for a child under the wrong group or a group with the wrong selection mode. Resolve the choice with the maintainer before proposing a dependent change. Never move, rename, restore, or delete a label.

### Choose the skills

Use the [sample](flight-deck.yaml) under `skills/setup/` in the plugin for new Autopilot settings. Keep the developer's choices for existing settings. The slot names below are relative to `autopilot`.

Look in `~/.claude/skills/` and the repo for installed skills. Offer only candidates that fit the slot. Show the maintainer what each would do.

| Slot | What to look for |
| --- | --- |
| `improve.scan` | Find improvements without writing files. Examples include `fallow` and `improve-codebase-architecture`. |
| `build.reproduce` | Reproduce a bug before the fix. Flight Deck ships `reproducing-bugs`. |
| `build.implement` | Offer the bundled [implement](../implement/SKILL.md) for test-driven changes, cleanup, and verification, or a chosen skill such as `tdd`. Preserve existing choices, including an empty list. |
| `build.finish` | Follow the repo's steps before a push. |
| `check.review` | Offer [review](../review/SKILL.md) for one fresh agent or [panel](../panel/SKILL.md) for three different models. Explain the extra calls and check which models the host can use. Keep other choices such as `code-review` or `ponytail-review`. |
| `watch.bots` | Read review bot logins, completion marks on the head commit, findings, and severity. Check that a candidate such as `resolve-pr-feedback` covers all four. |

If a bundled name would shadow a personal skill, offer the repo path when available.

Verify every proposed and existing entry. For a bare name, look for `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` first, then `~/.claude/skills/<name>/SKILL.md`. A path with a slash must point to a `SKILL.md` inside the repo. Report missing files and offer a replacement or an empty list. Never add an unverified skill. With an empty `review` slot, check still proves the work. With an empty `bots` slot, watch stops.

With an empty or missing `scan` slot, improve stops before it reads Linear. Under `autopilot.improve`, propose `cap: 3` when the cap is missing or invalid. The cap limits new suggestions per run across all scanners. Preserve any nonnegative integer, including 0, which turns off scanning.

### Configure commands and worktrees

Check package scripts, project docs, build files, and CI. Fill `autopilot.commands` with the repo's actual install, test, typecheck, lint, prePush, and start commands. Ask about missing or conflicting commands. Include every required pre-push check. List tests that run only in CI under `ciOnly`. Confirm which steps don't apply before leaving lists empty. Set `autopilot.worktrees` to the repo's worktree parent, using `.worktrees` by default.

## 4. Show the proposal

Show the exact diff for each edit and the full contents of each new file, including any proposed local skill. For Autopilot setup, include the CI findings, labels to reuse or create, and any entry labels that could make existing issues eligible. If nothing needs changing, report that and stop. Ask which changes the maintainer accepts. A destination or team choice alone approves no writes. Wait for approval of the proposed edits. If they decline, leave the affected settings alone. If partial approval changes the proposal, show the revised edits and confirm them before writing. Never write an incomplete `autopilot` section.

1. Recheck the files and, for Autopilot setup, team labels before applying the approved changes. Skip changes someone already made. If a conflict changes the proposal, show the revised edits and ask again.
2. In Autopilot setup only, call Linear's `save_issue_label` for each approved missing label. Supply the team's UUID as `teamId` and the label's `name`. Omit `id` to create. For the group, set `isGroup: true` and `groupType: "singleSelect"`. Create children only after confirming the group exists. Pass its ID as `parent` for each child. Leave `parent` unset for new entry and suggestion labels.
3. Apply only approved file edits. Check that every destination resolves inside the repo before writing. Write an approved local skill before adding its path to the root YAML. Never add a reference to a missing or declined file. If any write fails, stop and report what succeeded and what remains.

## 5. Verify

Read back the changed files. Compare approved values, including tool and reviewer policies, and check that unrelated settings survived. Resolve each new local skill path and check its name and links. For Autopilot setup, also verify the team labels and skill paths. Report what changed, what you checked, and any gaps. Leave the changes for the maintainer to review. Before scheduling Autopilot runs, point to [the first-run checks](../../docs/schedule-build-and-check.md).
