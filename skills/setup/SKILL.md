---
name: setup
description: Set up Flight Deck in this repo or check an existing setup. Ask the maintainer before creating Linear labels or editing files.
disable-model-invocation: true
---

# /flight-deck:setup

Work with the maintainer in the repo where they started the session. On a second run, compare what the flows need with what's there. Keep choices that still work.

Limit writes to approved labels in Linear and approved edits to `flight-deck.toml` and `AGENTS.md` at the repo root. Leave the edits unstaged. Never switch branches, commit, push, change GitHub, start a flow, or create a scheduled task. Inspect the repo's commands and skills without running them.

## 1. Check access and confirm the team

1. Find the Git root and read `git remote get-url origin`. Use origin's host, owner, and repo for every GitHub read, even when `gh` defaults to another repo. Omit credentials from output.
2. Check `gh auth status --hostname <host>`. Call `list_teams` on the Linear MCP server. If the checkout, GitHub origin, login, or Linear connection is missing, say what's missing and stop before any write.
3. Read the root `AGENTS.md`, the docs it points to, and `flight-deck.toml` if they exist. Ask which Linear team to use. Suggest the team the repo names. Confirm the team's name, key, and UUID with `get_team`. Never guess between matches.

## 2. Check CI without changing it

Read **Confirm CI can't merge a factory pull request** in `${CLAUDE_PLUGIN_ROOT}/docs/schedule-build-and-check.md`. Work through all six steps using only reads. Treat each change the guide describes as a recommendation for the maintainer. Check the current default branch on origin, since the checkout can be behind. Flag local workflow changes separately.

- Check the Actions defaults and follow the triggers for `flight-deck/` branches and their pull requests through called workflows. For each job that can approve, merge, or queue, report the workflow file, job ID, and effective permission or credential. Say whether an approval would count under the rules on the default branch.
- Check the default branch's rules, bypasses, and who can update or queue after approval. Include jobs a branch could add. Check access to secrets, environments, and self-hosted runners. Never request or print secret values.
- Report each failure and each check you couldn't verify, including missing admin access. A missing workflow or a denied read doesn't prove CI is safe. If anything fails or remains unknown, tell the maintainer to keep the tasks manual. Continue with the local setup.

## 3. Prepare the changes

### Match the Linear labels

Call `list_issue_labels` with `team` set to the confirmed UUID, `includeGroups: true`, and `includeArchived: true`. Follow every cursor. If the read fails, stop before any write. Compare names, group membership, and selection mode.

- Use the repo record's two entry labels when present. Otherwise propose `flight-bug` and `flight-feature`. Offer to reuse existing labels such as `ready-for-agent`. Explain that build can take issues already carrying those labels. Use two distinct labels outside `flight-status`. Create only the names the maintainer chooses.
- Use `improve` in `[labels]` for the suggestion label, or propose `flight-improve`. Keep it ungrouped so it can stay on the issue when the maintainer adds the feature label. Never use either entry label, `flight-bug`, `flight-feature`, `flight-status`, or a flight status for suggestions. Flag any overlap by name or ID. Never propose reusing a suggestion label for entry.
- Find the single-select group `flight-status` and its children `building`, `checking`, `review`, `watching`, and `needs-you`. Propose only the missing group and children.
- Leave existing labels alone. If a name is archived, ambiguous, or the wrong kind, report the conflict. Do the same for a child under the wrong group or a group with the wrong selection mode. Resolve the choice with the maintainer before proposing a dependent change. Never move, rename, restore, or delete a label.

### Choose the skills

Read [the sample](flight-deck.toml) at `${CLAUDE_PLUGIN_ROOT}/skills/setup/flight-deck.toml`. Use it for a new record and set `[labels]` to the chosen names. For an existing record, propose only missing or broken entries. Preserve comments, custom names, skill order, and empty lists. If the TOML won't parse, ask how to repair it before editing.

Look in `~/.claude/skills/` and the repo for installed skills. Offer only candidates that fit the slot. Show the maintainer what each would do.

| Slot | What to look for |
| --- | --- |
| `improve.scan` | Find improvements without writing files. Examples include `fallow` and `improve-codebase-architecture`. |
| `build.reproduce` | Reproduce a bug before the fix. Flight Deck ships `reproducing-bugs`. |
| `build.implement` | Build a bug fix or feature, for example with `tdd`. |
| `build.finish` | Follow the repo's steps before a push. |
| `check.review` | Review the change, for example with `code-review` and `ponytail-review`. |
| `watch.bots` | Read review bot logins, completion marks on the head commit, findings, and severity. Check that a candidate such as `resolve-pr-feedback` covers all four. |

Verify every proposed and existing entry. For a bare name, look for `${CLAUDE_PLUGIN_ROOT}/skills/<name>/SKILL.md` first, then `~/.claude/skills/<name>/SKILL.md`. A path with a slash must point to a `SKILL.md` inside the repo. Report missing files and offer a replacement or an empty list. Never add an unverified skill. With an empty `review` slot, check still proves the work. With an empty `bots` slot, watch stops.

With an empty or missing `scan` slot, improve stops before it reads Linear. Under `[improve]`, propose `cap = 3` when the cap is missing or invalid. The cap limits new suggestions per run across all scanners. Preserve any nonnegative integer, including 0, which turns off scanning.

### Fill gaps in AGENTS.md

Find the install, test, typecheck, and lint commands in the repo's docs, package scripts, build files, and CI. Include any other required pre-push checks. Ask about missing or conflicting commands. If a check doesn't apply, record that decision.

Propose the smallest edit that names the Linear team and key and gives the commands. Keep existing instructions and links that already cover them. Include the repo's worktree folder if it specifies one. Create `AGENTS.md` if it doesn't exist.

## 4. Ask before writing

If nothing needs to change, go to step 5. Otherwise, show the CI result, the team and labels to reuse or create, and the exact edits to both files. For new files, show their contents. Ask which changes the maintainer accepts, including the skills in each slot. Wait for an answer. A team choice alone approves no writes.

If the maintainer declines everything, go to step 5 without writing. For a partial approval, omit the declined changes. If that changes another edit, confirm the revised proposal before writing. Leave the record alone if the maintainer declines a required entry label without choosing another.

1. Recheck the team labels and files before applying the approved changes. Skip changes someone already made. If a conflict changes the proposal, show the revised edits and ask again.
2. For each missing, approved label, call Linear's `save_issue_label` with the team's UUID as `teamId` and the label's `name`. Omit `id` to create. For the group, set `isGroup: true` and `groupType: "singleSelect"`. Create children only after confirming the group exists. Pass its ID as `parent` for each child. Leave `parent` unset for new entry and suggestion labels.
3. Apply only approved file edits. Preserve unrelated work. Never write through a symlink outside the repo. If any write fails, stop, report what succeeded, and leave it in place for the next run.

## 5. Verify the result

Read the team labels and both files again. Check the names and group membership against the record, verify each skill path, and confirm the team and commands. Report what changed and what still needs attention. Include the CI result even if the maintainer declined every change. If a required label, file, skill, or command is missing, explain how to finish setup and stop.

Leave the diff for the maintainer to review and commit under the repo's rules. Once the changes reach the default branch, suggest a hand run of `/flight-deck:build`. With no ready issues, it should say that nothing waits. Otherwise it can take an issue.

Point the maintainer to [How to schedule build and check](../../docs/schedule-build-and-check.md) in the plugin for the first-run tests and optional watch and improve tasks.
