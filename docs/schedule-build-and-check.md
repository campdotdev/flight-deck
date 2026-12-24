# How to schedule build and check

First check whether Claude Desktop can start `/flight-deck:build` and `/flight-deck:check`. An [earlier run](#first-run-record) failed with the explicit-command setting Flight Deck uses today. The successful runs that followed used a different setting.

Create one task per flow and keep each on **Manual** for the five first-run tests. If the [launch test](#1-the-task-runs-the-flow) fails, run the command directly in Claude Code. Enable hourly runs only after the checks pass. Each run works one issue and ends.

The steps follow Anthropic's [Schedule recurring tasks in Claude Code Desktop](https://code.claude.com/docs/en/desktop-scheduled-tasks), read on 2026-12-04. Where those docs leave a step open, this guide says so, and a first-run test answers it.

## Before you start

- Run both flows by hand on real issues until they do what you expect. The README's "Run a flow by hand" section covers it.
- When you update Flight Deck, repeat [the launch test](#1-the-task-runs-the-flow) for each scheduled flow before relying on its schedule. Desktop can handle a task prompt differently from a command you type.
- Install Claude Desktop 1.1.5368 or later.
- Confirm that the repo's CI can't merge an Autopilot pull request or give it an approval that counts, as the next section says.
- Turn on **Keep computer awake** in **Settings > Desktop app**, or in **Settings > This computer > System**. Desktop runs a task only while the app is open and the Mac is awake, and a closed lid still puts the Mac to sleep. After a sleep, Desktop starts one catch-up run for the latest missed hour in the past seven days.

## Confirm CI can't merge an Autopilot pull request

`bin/flight-github` pushes `flight-deck/<issue>` to the repo itself, so the repo's CI runs the branch's code with whatever token its workflows grant. Before a task runs unattended, confirm that no job a `flight-deck/` branch starts can merge its pull request, or give it an approval that counts toward the merge.

A push to the branch, and its pull request, run the workflow files on the branch, and build can change those files. A job that build adds can ask for `contents: write` and read the repo's secrets, whatever the default branch's workflows hold. Steps 1 to 3 cover the workflows you have. Steps 4 to 6 cover the ones a branch adds.

1. Read the repo's Actions settings. Only an admin's `gh` login can read them:

	```sh
	gh api repos/<owner>/<repo>/actions/permissions/workflow
	```

	`can_approve_pull_request_reviews` must be `false`, unless a workflow has to open pull requests. While it is `true`, any job that holds `pull-requests: write` can approve a pull request. To turn it off, clear **Allow GitHub Actions to create and approve pull requests** under **Settings > Actions > General** on GitHub.

	The same setting lets a workflow open a pull request. If the repo has such a workflow, such as a release workflow that opens a version pull request, leave the setting on and require a code owner's review in step 4.
2. Note `default_workflow_permissions` from the same output. A job with no `permissions` block, in neither the job nor its workflow, gets this default.
3. In `.github/workflows/`, read every workflow's `on` triggers and filters. Follow each event that can run a job for an Autopilot branch or its pull request, including reviews (`pull_request_review`) and comments (`issue_comment`). Include jobs started by other workflows and jobs in reusable workflows they call. For each job, check the token permissions it receives after workflow and job overrides. Check `contents: write` for merge access and `pull-requests: write` for approval and queue access. Remove permissions that let the job take any of those actions.
4. Read the repo's merge settings and rulesets:

	```sh
	gh api repos/<owner>/<repo> --jq '{allow_auto_merge}'
	gh api repos/<owner>/<repo>/rulesets
	```

	In **Settings > Rules > Rulesets**, open the active rulesets that target the default branch, including inherited rulesets. Require a pull request with at least one approval and check that CI cannot bypass that rule. If you left the setting in step 1 on, also add a `.github/CODEOWNERS` file that names only you as the owner of every file. Merge it to the default branch first, because GitHub reads the file from there. Then select **Require review from Code Owners** in the ruleset. A job can still approve a pull request, but its approval can't meet the rule. An approval allows the merge to proceed, so also check who can update the branch after approval. For example, use a separate **Restrict updates** ruleset with only the maintainer on its bypass list. Set that entry to **For pull requests only**. Check existing release jobs before restricting updates. If the repo uses a merge queue, verify who can add an approved pull request to it. Keep both tasks on **Manual** until you verify that even a job added by the Autopilot branch cannot merge or queue its pull request after approval.
5. Check repository and organization secrets available to this repo under **Settings > Secrets and variables > Actions**. Remove the job's access to any credential that can approve, merge, or queue its pull request or bypass the ruleset. Include personal access tokens and GitHub App private keys. Under **Settings > Environments**, check each environment that holds such a credential. Restrict deployment to the default branch. Check that workflows on that branch also keep the credential out of jobs that run Autopilot-controlled code.
6. Under **Settings > Actions > Runners**, check every self-hosted runner an Autopilot job can use, including organization runners. Verify that none of those hosts gives the job access to a credential listed in step 5.

Record what you found in [First-run record](#first-run-record).

## Create the build task

Desktop offers **Manual** at creation in the dialog with **Only on this computer** at the top and in the full-page local task form. If **Only on this computer** appears under **Advanced settings**, that form offers **Manual** only after creation. Stop setup there.

1. In the **Code** tab, click **Scheduled** in the sidebar, or in the sidebar's **More** menu.
2. Click **New task**. If a menu offers **Create with Claude** and **Set up manually**, select **Set up manually**. If the dialog opens with **Only on this computer** at the top, turn it on before filling in the form. If a menu offers **Local** and **Cloud**, select **Local**.
3. In **Name**, enter the repo's name and the flow, such as `shaders build`. Desktop turns the name into the task's folder name, `shaders-build`, so it must be unique.
4. In the instructions box, enter only `/flight-deck:build`. With no issue named, build takes the oldest ready issue of the highest priority, or ends when nothing waits.
5. If the form requires a **Description**, enter a short description of the task.
6. For the working folder, select the repo's main checkout, such as `~/Documents/shaders`.
7. Under **Trigger** or **Schedule**, select **Manual**. If the form does not offer **Manual**, stop before you click **Create**.
8. In the instructions box's toolbar, select **Auto** as the permission mode, and pick a model. Auto appears in the menu only when auto mode is available, which needs a supported model, such as Opus 4.6 or later. Never select **Bypass permissions**.
9. Click **Create**. If Desktop asks you to trust the folder, trust it. The task's detail page opens.
10. Leave **Worktree** off in the task's **Edit** form. Build and check create their own issue worktrees. With Desktop's **Worktree** setting on, 21 scheduled runs on Shaders left 21 additional worktrees in nine hours. The schedule stays **Manual** while you run the first-run tests.

## Create the check task

Repeat the steps for the build task, with two changes:

- In **Name**, enter the repo's name and `check`, such as `shaders check`.
- In the instructions box, enter only `/flight-deck:check`.

## Add a watch task later

`/flight-deck:watch` answers the review bots once check passes a pull request. Run it by hand on a few real pull requests first, as the README's "Answer the review bots" section says. Once those runs go the way you expect, create a third task the same way, with two changes:

- In **Name**, enter the repo's name and `watch`, such as `shaders watch`.
- In the instructions box, enter only `/flight-deck:watch`.

Set its schedule to **Hourly** once its first **Run now** passes. A watch run with nothing waiting queries Linear for `review` and reads each pull request it finds there, so its idle hour costs more than build's or check's.

## Schedule a scan

First, [choose scanners and triage a hand run](../README.md#scan-the-repo-and-triage-suggestions). To run improve on a schedule, follow the build task steps. Use a name such as `shaders improve` and enter only `/flight-deck:improve` in the instructions.

Use **Run now** once. Check that the run skipped suggestions from the hand run and filed at most the cap in new issues. Each new issue must carry only the suggestion label. Choose a schedule that gives you time to triage them, such as once a week. Let each run finish before starting another. Two overlapping runs can both read the same list before either files its suggestions.

## Run the first-run tests

Run each test once with **Run now** on the task's detail page. To read what a run did, click its row in the task's **History** list, which opens the run's session. Record each result in [First-run record](#first-run-record). When a test fails, write down the failure and the smallest change that fixes it.

All five tests can share one build run. Before it, give one small bug the bug label that `autopilot.labels` in `flight-deck.yaml` names, `flight-bug` by default, and check that no other issue is ready, so that the run takes that bug.

### 1. The task runs the flow

Run the build task. The run passes when its session shows build's steps and the bug gains `building` before any other write.

All four Autopilot flows set `disable-model-invocation: true`. Claude Code [requires an explicit command](https://code.claude.com/docs/en/skills#control-who-invokes-a-skill). Keep the full command alone in the instructions box. Desktop passes it as task text, so check the session history for a successful skill invocation. An [earlier Desktop run](#first-run-record) refused the call. If that happens, keep the task on **Manual** and run the command directly in Claude Code. Leave the flag in place.

If the flow starts but can't reach Linear, record that separately.

Once build has labelled the test issue `checking` and its pull request's CI has finished, note the PR's URL and head commit. Run the check task with **Run now**. If check picks another issue first, let that run finish and run check again. Record a pass when the run posts a verdict on the test issue in Linear that links to the recorded PR and names its head commit.

### 2. Auto mode runs the repo's commands without a stall

In the build session, and again in the check session, find the install, test, typecheck, lint, and prePush commands under `autopilot.commands` in `flight-deck.yaml`. The test passes when each one ran in both sessions, and no permission prompt waits in either.

Note every action auto mode blocked. The docs say auto mode goes back to prompting after 3 blocks in a row, or 20 in one session. They don't say what an unattended run in Desktop does then. Expect a stall that waits for you in the session, and record what happened.

### 3. The Bash sandbox applies in a scheduled run

The Desktop docs don't say whether the Bash sandbox applies to a scheduled run. The sandbox is off by default, and `~/.claude/settings.json` has no `sandbox` key unless you added one.

Before the test, check that `~/flight-deck-sandbox-probe` doesn't exist, so that the file you delete afterwards is the test's own. Then open the build run's session and ask Claude to run `touch ~/flight-deck-sandbox-probe` in the sandbox, with no retry outside it. Read the result of that first attempt. With the sandbox on, it fails with `Operation not permitted`, because the sandbox blocks writes outside the working folder and a temporary folder. With the sandbox off, it succeeds. Don't judge by whether the file exists: Claude can retry a command that the sandbox blocked outside the sandbox, and auto mode can allow the retry. Delete the file afterwards. Record whether the sandbox was on, and whether you want it on before the tasks stay on.

### 4. The run stays out of your working files

A run starts in the repo's main checkout, because the task's **Worktree** setting is off. Build and check do their work in a worktree of their own.

Before the build run, check that `git status --short` in the main checkout prints nothing. Then run `git rev-parse --abbrev-ref HEAD`, `git rev-parse HEAD`, and `git worktree list` there, and keep the output.

After the run, run all four again. The test passes when the status still prints nothing, the branch and commit match, and the only new worktree is the issue's own. Record these:

- Where build put the issue's worktree. Build makes it at the location in `autopilot.worktrees`, so on Shaders it lands in `.worktrees/` in the main checkout.
- Whether `.claude/worktrees/` gained a folder. With **Worktree** off, it must not.

A send-back adds one more case. The next build run finds the issue's worktree in `git worktree list` and works there. Record whether that run could edit it.

### 5. The run opens a draft pull request and leaves the default branch alone

Before the build run, run `git ls-remote origin HEAD`, and keep the commit it prints.

After the run, read the pull request:

```sh
gh pr view flight-deck/<issue> --repo <url> --json isDraft,author,headRefName
```

The test passes when the pull request is a draft on `flight-deck/<issue>` under your login, and `git ls-remote origin HEAD` prints the same commit as before. Auto mode allows a push to any branch of the repo, the default branch included. `bin/flight-github` is what refuses one.

## When a test fails

Write the failure and the smallest change that fixes it in the record, then run the test again.

When auto mode stalls on an ordinary command, add an allow rule for that command to `~/.claude/settings.json`. Desktop applies those rules to scheduled runs. Name the exact command, such as `Bash(pnpm test)`, because auto mode drops broad rules, such as `Bash(*)` and package-manager run commands. Never switch a task to **Bypass permissions**.

## Turn the schedule on

Once the CI audit and all five tests pass, open each task's **Edit** form, set the schedule to **Hourly**, and save it. Desktop starts each task a few minutes after the hour, at the same offset each time.

After the first hour in which nothing waits, open each task's **History**. The run passes when its session reads the repo's `flight-deck.yaml`, queries Linear for each label it looks for, and ends with no write. Build looks for each entry label, and check looks for `checking`. A label whose issues fill more than one page takes a query for each page. Record it.

History also lists skipped runs. Hover one to see why: the Mac was asleep, the task's previous run was still going, or other scheduled tasks were already running. The docs don't say whether a build run that is still going makes check skip its hour. Record it when you see it.

## First-run record

Fill in a row for each test. For a failure, add the smallest change that fixes it.

| Test | Date | Task | Result | What happened |
| :- | :- | :- | :- | :- |
| CI can't approve or merge | 2026-12-04 | none | Incomplete | The [Shaders CI audit](#shaders-ci-on-2026-12-04) recorded the current workflows and settings. It did not establish who could merge or queue an approved pull request. |
| CI can't approve or merge | 2026-12-05 | none | Fail | The December 4 audit found no required approval and did not cover jobs an Autopilot branch could add. Keep both tasks on Manual until steps 1 to 6 pass. |
| CI can't approve or merge | 2026-12-06 | none | Fail | Read with the maintainer's `gh` login at `origin/main` commit `cdb67f3e`. Steps 1 to 3 pass: approval is off on the repo and the organization, the default token is `read`, and the workflows are unchanged since `e6478779`. Step 4 fails: no ruleset requires an approval. The "Code review" ruleset only asks Copilot to review. A workflow that an Autopilot branch adds can ask for `contents: write`. With no approval required, only the four required checks stand between that job and a merge or a merge-queue entry. Step 5: the only secret is `NPM_TOKEN`. It can't approve or merge, but any job an Autopilot branch adds can read it and publish to npm. The `copilot` environment holds no secrets. Step 6 passes: no self-hosted runner is registered. Fix: require one approval in a ruleset on `main`. Organization admins already bypass "main: required checks", which keeps the maintainer able to merge a pull request opened under their own login. |
| CI can't approve or merge | 2026-12-06 | none | Incomplete | Added the ruleset "main: require an approval" on the default branch. It requires one approval, dismisses an approval when a new commit lands, and requires the latest push to be approved by someone other than its pusher. Organization admins can bypass it, as they can bypass "main: required checks", so the maintainer still merges without an approval. A job that an Autopilot branch adds runs as `github-actions[bot]`, which can't approve or bypass the ruleset. The audit has yet to verify whether that job can merge or queue a pull request after someone approves it. Keep both tasks on **Manual** until step 4 is complete. `NPM_TOKEN` stays readable by such a job. It can publish to npm but can't merge. The ruleset doesn't limit an Autopilot session, which uses the maintainer's `gh` login and so can bypass it. |
| CI can't approve or merge, step 5 again | 2026-12-07 | none | Pass | Deleted `NPM_TOKEN` from the repo's Actions secrets, so a job that an Autopilot branch adds can no longer read it. No workflow on `main` used it. `release.yml` publishes through npm trusted publishing, and the 0.23.0 release on November 23 ran without the token. The repo now has no Actions secret of its own. |
| CI can't merge, steps 1 and 4 again | 2026-12-07 | none | Pass | Read from the settings, not tested with a job. The setting in step 1 is on again for the repo and the organization, and `release.yml` needs it to open its version pull request. So a job can approve a pull request. shaders#330 added a `CODEOWNERS` file that names only the maintainer, and the ruleset "main: require an approval" now requires a code owner's review, so a job's approval can't meet it. Autopilot pull requests open under the maintainer's login, and GitHub lets nobody approve their own pull request. No approval can therefore make an Autopilot pull request ready for a job to merge or queue. Only an organization admin can bypass the ruleset, which is how the maintainer merges. |
| 1. The task runs the flow | 2026-12-04 | build | Fail | The plugin at `476f283` set `disable-model-invocation: true` on build, so the Skill tool refused the run. The next test used a version with the flag unset on build and check. |
| 1. The task runs the flow | 2026-12-04 | build | Pass | With the plugin at `af3e97b`, build reproduced SHA-164 with a failing a11y test, fixed it, and opened shaders#323. |
| 1. The task runs the flow | 2026-12-04 | check | Pass | The task's Hourly schedule started it. Check posted a pass verdict on `6a77a3b6` and marked shaders#323 ready. |
| 2. Auto mode runs the repo's commands | 2026-12-04 | build | Pass | The session ran in `auto` mode. It ran `pnpm test`, Playwright's a11y suite, `fallow audit`, and `pnpm format:check`, and committed and pushed. Auto mode blocked nothing and nothing waited for a person. The one refusal came from Desktop's worktree hook, not auto mode. See test 4. |
| 2. Auto mode runs the repo's commands | 2026-12-04 | check | Pass | The session ran in `auto` mode. It ran `pnpm install --frozen-lockfile`, Playwright's a11y suite, and `pnpm test`, `typecheck`, `lint`, and `format:check`, and started two review subagents. Auto mode blocked nothing. |
| 3. The Bash sandbox applies | 2026-12-06 | build, check | Incomplete | None of the 21 runs included the `touch` probe. Neither `~/.claude/settings.json` nor Shaders' `.claude/settings.json` sets `sandbox`. The Bash tool description in every run has no sandbox section. No command set `dangerouslyDisableSandbox`, and no command failed with `Operation not permitted`. Build ran `git worktree add` into the main checkout, outside its run's folder, with no error. Run the probe in a scheduled build session and record the first attempt before deciding whether to enable the sandbox. |
| 3. The Bash sandbox applies | 2026-12-07 | build | Off | The first attempt at `touch ~/flight-deck-sandbox-probe` succeeded, with no `dangerouslyDisableSandbox`. The probe ran from the command line, not in the Desktop app: a fork of a finished scheduled build session, with the Claude Code version that Desktop bundles, 2.1.335, in `auto` mode. It used the `--settings` that Desktop passed to a scheduled build running at the time. Those settings list folders under `sandbox` that commands can't write to, but don't turn the sandbox on. The user and project settings don't either. The scheduled runs themselves agree: the Bash tool description in each of the 21 runs recorded on December 6 has no sandbox section. |
| 3. The Bash sandbox applies | 2026-12-09 | build, check | Off | Read from the transcripts that Desktop saves under `~/.claude/projects/` for the 132 scheduled runs from December 5 to December 9. They hold 265 Bash results, and each one records `"sandboxed":false`. No command set `dangerouslyDisableSandbox`. The sandbox doesn't apply in a scheduled run. Leave it off for now. `bin/flight-github` already refuses a push to the default branch, and the Shaders ruleset keeps a job from merging. The sandbox would add a guard against writes outside the checkout, but it would need allow rules for the places the repo's commands write, such as the pnpm store. Turn it on when a run writes outside the checkout where it shouldn't. |
| 4. The worktree keeps a run out of your files | 2026-12-05 | build | Fail | The main checkout's branch and files were unchanged. Desktop made `.claude/worktrees/<name>` on branch `claude/<name>` for every run, idle ones included, and removed none: 21 worktrees in 9 hours, which `du` puts at 25 GB with their `node_modules`. Build put the issue's worktree inside its run's worktree, because an edit hook refused the main checkout's `.worktrees/`. Fix: leave the task's **Worktree** setting off, so each run starts in the main checkout and works in the issue's own worktree. |
| 4. The run stays out of your files | 2026-12-06 | build, check | Incomplete | With **Worktree** off, 38 scheduled runs from 07:01 on December 5 to 15:06 on December 6 started in the main checkout. They left no worktree behind, and the checkout is clean on `main`. All 38 were idle, so no scheduled build has made an issue's worktree from the main checkout yet. Run the test on the next labelled issue. |
| 4. The run stays out of your files | 2026-12-06 | build | Pass | **Run now** with **Worktree** off built SHA-360 and opened shaders#327 in 5 minutes. The main checkout stayed clean on `main` at `56177284`. The only new worktree was `.worktrees/flight-deck-SHA-360`, `.claude/worktrees/` gained no folder, and no hook refused an edit. |
| 4. The run stays out of your files, after a send-back | 2026-12-06 | check, build | Pass | The schedule started every run. At 18:11, check sent shaders#327 back with one finding. At 21:00, build found `.worktrees/flight-deck-SHA-360`, fixed the finding there, and pushed `dff6ff1f`. The main checkout stayed clean on `main` at `56177284`, and neither run left a new worktree. The check run at 21:11 ended without a verdict, because CI finished at 21:14. |
| 5. Draft pull request, default branch alone | 2026-12-05 | build | Pass | shaders#323 opened as a draft on `flight-deck/SHA-164` under the maintainer's login. `origin HEAD` stayed `c9b22992`. |
| Idle run ends after its label queries | 2026-12-05 | build | Pass | 9 idle runs from 22:08 on December 4 to 06:01 on December 5. Each read `flight-deck.toml`, with `AGENTS.md` loaded through `CLAUDE.md`, queried `flight-bug` and `flight-feature`, and wrote nothing. Each took about a minute. |
| Idle run ends after its label queries | 2026-12-05 | check | Pass | 7 idle runs over the same hours. Each read `flight-deck.toml`, checked that its review slots exist, queried `checking`, and wrote nothing. A run at 22:11 found SHA-164 with CI still running and ended without a verdict. |

### Shaders CI on 2026-12-04

An agent read `campdotdev/shaders` at `origin/main` commit `e6478779`, with the maintainer's `gh` login.

- `can_approve_pull_request_reviews` is `false` on the repo and on the `campdotdev` organization, and `default_workflow_permissions` is `read`. The dry runs found the setting on, and it has since been turned off.
- The audit identified `ci.yml` and `react-doctor.yml` on `pull_request`. Every `push` trigger was limited to `main`, and no workflow ran on `pull_request_target` or `workflow_run`.
- `ci.yml` has no `permissions` block, so its jobs get the `read` default.
- `react-doctor.yml` grants `pull-requests: write`, `issues: write`, and `statuses: write`, with `contents: read`. The approval setting prevents its token from approving a pull request. The audit did not verify whether the job could add it to the merge queue.
- `release.yml` holds `contents: write` and runs only on a push to `main`.
- No ruleset requires an approval. "main: required checks" requires four checks and the merge queue, and organization admins can bypass it. Auto-merge is off. No self-hosted runner is registered.
