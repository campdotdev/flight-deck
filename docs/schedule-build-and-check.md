# How to schedule build and check

A factory runs on its own once two Claude Desktop scheduled tasks start its flows. One task runs `/flight-deck:build` and the other runs `/flight-deck:check`, each once an hour. Each run starts a factory session that works one issue and ends. This guide creates both tasks, runs the five first-run tests, and then turns the hourly schedule on.

The steps follow Anthropic's [Schedule recurring tasks in Claude Code Desktop](https://code.claude.com/docs/en/desktop-scheduled-tasks), read on 2026-12-04. Where those docs leave a step open, this guide says so, and a first-run test answers it.

## Before you start

- Run both flows by hand on real issues until they do what you expect. The README's "Run a flow by hand" section covers it.
- Install Claude Desktop 1.1.5368 or later.
- Confirm that the repo's CI can't approve or merge a factory pull request, as the next section says.
- Turn on **Keep computer awake** in **Settings > Desktop app**, or in **Settings > This computer > System**. Desktop runs a task only while the app is open and the Mac is awake, and a closed lid still puts the Mac to sleep. After a sleep, Desktop starts one catch-up run for the latest missed hour in the past seven days.

## Confirm CI can't approve or merge a factory pull request

`bin/flight-github` pushes `flight-deck/<issue>` to the repo itself, so the repo's CI runs the branch's code with whatever token its workflows grant. Before a task runs unattended, confirm that no job a `flight-deck/` branch starts can approve or merge its pull request.

A push to the branch, and its pull request, run the workflow files on the branch, and build can change those files. A job that build adds can ask for `contents: write` and read the repo's secrets, whatever the default branch's workflows hold. Steps 1 to 3 cover the workflows you have. Steps 4 to 6 cover the ones a branch adds.

1. Read the repo's Actions settings. Only an admin's `gh` login can read them:

	```sh
	gh api repos/<owner>/<repo>/actions/permissions/workflow
	```

	`can_approve_pull_request_reviews` must be `false`. While it is `true`, any job that holds `pull-requests: write` can approve a pull request. To turn it off, clear **Allow GitHub Actions to create and approve pull requests** under **Settings > Actions > General** on GitHub.
2. Note `default_workflow_permissions` from the same output. A job with no `permissions` block, in neither the job nor its workflow, gets this default.
3. Read each workflow in `.github/workflows/` on the default branch. A `flight-deck/` branch starts the workflows that run on `pull_request` once its pull request opens, and those that run on `push` with no branch filter that leaves it out. No such job may hold `contents: write`, because merging through the API needs it. The same holds for a workflow on `pull_request_target` or `workflow_run`, which runs with the base repo's token even for a branch's pull request.
4. Read the repo's merge settings and rulesets:

	```sh
	gh api repos/<owner>/<repo> --jq '{allow_auto_merge}'
	gh api repos/<owner>/<repo>/rulesets
	```

	A ruleset on the default branch must require a pull request with at least one approval, and no GitHub App may be on its bypass list, GitHub Actions included. You merge through your bypass. A job can't approve, and it isn't you, so it can't merge whatever token it holds. If a workflow on the default branch pushes to that branch, such as a release job, the ruleset blocks its push too, so check those jobs before you add the ruleset.
5. Read the Actions secrets under **Settings > Secrets and variables > Actions**, the organization's included. A job that a branch adds can read any of them. None may hold a credential that can bypass the ruleset or approve a pull request, such as a personal access token or a GitHub App's private key. Move any such credential to an environment restricted to the default branch. Under **Settings > Environments**, check the secrets and deployment rules for each existing environment. If it holds a credential that can approve a pull request or bypass the ruleset, verify that its rules allow only the default branch. A factory branch or its pull request must not be able to deploy there.
6. Read the self-hosted runners under **Settings > Actions > Runners**, the organization's included. A job that a branch adds can pick any runner the repo may use, and run code on its host. The repo may use none whose host holds a credential that step 5 rules out.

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
10. Click the pencil icon to open the **Edit** form. Select **Worktree**, which appears only after the task exists and only for a folder that is a git repository. Save the form. The schedule stays **Manual** while you run the first-run tests.

## Create the check task

Repeat the steps for the build task, with two changes:

- In **Name**, enter the repo's name and `check`, such as `shaders check`.
- In the instructions box, enter only `/flight-deck:check`.

## Run the first-run tests

Run each test once with **Run now** on the task's detail page. To read what a run did, click its row in the task's **History** list, which opens the run's session. Record each result in [First-run record](#first-run-record). When a test fails, write down the failure and the smallest change that fixes it.

All five tests can share one build run. Before it, give one small bug the bug label that `[labels]` in `flight-deck.toml` names, `flight-bug` by default, and check that no other issue is ready, so that the run takes that bug.

### 1. The task runs the flow

Run the build task. The run passes when its session shows build's steps and the bug gains `building` before any other write.

A scheduled task's instructions don't run as a typed slash command. Claude reads `/flight-deck:build` as text and starts the skill with its Skill tool, so build and check leave `disable-model-invocation` unset. A skill that sets it refuses a scheduled run. The Desktop docs don't say whether a scheduled run gets the Linear MCP server, or only the servers in config files. Record it if the run can't reach Linear.

Once build has set `checking` and the pull request's CI has finished, run the check task the same way. It passes when check posts a verdict.

### 2. Auto mode runs the repo's commands without a stall

In the build session, and again in the check session, find the commands that the repo's `AGENTS.md` names: install, test, typecheck, lint, and every other command that must pass before a push. The test passes when each one ran in both sessions, and no permission prompt waits in either.

Note every action auto mode blocked. The docs say auto mode goes back to prompting after 3 blocks in a row, or 20 in one session. They don't say what an unattended run in Desktop does then. Expect a stall that waits for you in the session, and record what happened.

### 3. The Bash sandbox applies in a scheduled run

The Desktop docs don't say whether the Bash sandbox applies to a scheduled run. The sandbox is off by default, and `~/.claude/settings.json` has no `sandbox` key unless you added one.

Before the test, check that `~/flight-deck-sandbox-probe` doesn't exist, so that the file you delete afterwards is the test's own. Then open the build run's session and ask Claude to run `touch ~/flight-deck-sandbox-probe` in the sandbox, with no retry outside it. Read the result of that first attempt. With the sandbox on, it fails with `Operation not permitted`, because the sandbox blocks writes outside the working folder and a temporary folder. With the sandbox off, it succeeds. Don't judge by whether the file exists: Claude can retry a command that the sandbox blocked outside the sandbox, and auto mode can allow the retry. Delete the file afterwards. Record whether the sandbox was on, and whether you want it on before the tasks stay on.

### 4. The worktree keeps a run out of your working files

Before the build run, check that `git status --short` in the repo's main checkout prints nothing. Then run `git rev-parse --abbrev-ref HEAD`, `git rev-parse HEAD`, and `git worktree list` there, and keep the output.

After the run, run all four again. The test passes when the status still prints nothing, the branch and commit match, and Desktop's worktrees don't pile up. While git doesn't ignore `.claude/worktrees/`, its line in the status doesn't count. Record these:

- The path and branch of the worktree that Desktop made for the run. The docs put it under `<repo>/.claude/worktrees/` unless **Settings > Code** sets another **Worktree location**. They name no branch pattern.
- Where build put the issue's own worktree. Build makes it at the folder the repo's docs name, so on Shaders it lands in `.worktrees/` inside Desktop's worktree. The hand runs from T3 Code worktrees nested it the same way.
- Whether `git check-ignore -q .claude/worktrees/x` in the main checkout exits 0. If it doesn't, add `.claude/worktrees/` to `.git/info/exclude`.
- What happens to Desktop's worktree afterwards. The docs cover only archived sessions. Desktop keeps a worktree that has uncommitted changes, and removes it about 30 days after the session is archived. They don't say whether a finished run's worktree stays, or whether Desktop archives a scheduled run on its own. Look again a day later. If finished runs' worktrees stay, the test fails until a cleanup you run removes them, because each hourly run adds one. Keep both tasks on **Manual** until then.

A send-back adds one more case. The next build run finds the issue's worktree in `git worktree list`, inside the earlier run's Desktop worktree, and works there. Record whether that run could edit it, or whether a worktree check refused the edit.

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

Once all five tests pass, open each task's **Edit** form, set the schedule to **Hourly**, and save it. Desktop starts each task a few minutes after the hour, at the same offset each time.

After the first hour in which nothing waits, open each task's **History**. The run passes when its session reads the repo record and the repo's `AGENTS.md`, queries Linear for each label it looks for, and ends with no write. Build looks for each entry label, and check looks for `checking`. A label whose issues fill more than one page takes a query for each page. Record it.

History also lists skipped runs. Hover one to see why: the Mac was asleep, the task's previous run was still going, or other scheduled tasks were already running. The docs don't say whether a build run that is still going makes check skip its hour. Record it when you see it.

## First-run record

Fill in a row for each test. For a failure, add the smallest change that fixes it.

| Test | Date | Task | Result | What happened |
| :- | :- | :- | :- | :- |
| CI can't approve or merge | 2026-12-04 | none | Pass | See [Shaders CI on 2026-12-04](#shaders-ci-on-2026-12-04). |
| CI can't approve or merge | 2026-12-05 | none | Fail | Steps 4 to 6 came after the 2026-12-04 read. That read found no ruleset that requires an approval, so nothing stops a job that a `flight-deck/` branch adds from merging its pull request. Fix: add the ruleset, and read the secrets. |
| 1. The task runs the flow | 2026-12-04 | build | Fail | The plugin at `476f283` set `disable-model-invocation: true` on build, so the Skill tool refused the run. Fix: unset it on build and check. |
| 1. The task runs the flow | 2026-12-04 | build | Pass | With the plugin at `af3e97b`, build reproduced SHA-164 with a failing a11y test, fixed it, and opened shaders#323. |
| 1. The task runs the flow | 2026-12-04 | check | Pass | The task's Hourly schedule started it. Check posted a pass verdict on `6a77a3b6` and marked shaders#323 ready. |
| 2. Auto mode runs the repo's commands | 2026-12-04 | build | | Both runs finished with no one watching. Prompts and blocks not yet read from the sessions. |
| 2. Auto mode runs the repo's commands | 2026-12-04 | check | | Same as build. |
| 3. The Bash sandbox applies | | build | | |
| 4. The worktree keeps a run out of your files | 2026-12-05 | build | Fail | The main checkout's branch and files were unchanged. Desktop made `.claude/worktrees/<name>` on branch `claude/<name>` for every run, idle ones included, and removed none: 21 worktrees in 9 hours, which `du` puts at 25 GB with their `node_modules`. Build put the issue's worktree inside its run's worktree, because an edit hook refused the main checkout's `.worktrees/`. |
| 5. Draft pull request, default branch alone | 2026-12-05 | build | Pass | shaders#323 opened as a draft on `flight-deck/SHA-164` under the maintainer's login. `origin HEAD` stayed `c9b22992`. |
| Idle run ends after its label queries | | build | | |
| Idle run ends after its label queries | | check | | |

### Shaders CI on 2026-12-04

An agent read `campdotdev/shaders` at `origin/main` commit `e6478779`, with the maintainer's `gh` login.

- `can_approve_pull_request_reviews` is `false` on the repo and on the `campdotdev` organization, and `default_workflow_permissions` is `read`. The dry runs found the setting on, and it has since been turned off.
- A `flight-deck/` branch starts only `ci.yml` and `react-doctor.yml`, on `pull_request`. Every `push` trigger is limited to `main`, and no workflow runs on `pull_request_target` or `workflow_run`.
- `ci.yml` has no `permissions` block, so its jobs get the `read` default.
- `react-doctor.yml` grants `pull-requests: write`, `issues: write`, and `statuses: write`, with `contents: read`. With the setting off, it can comment but can't approve, and without `contents: write` it can't merge.
- `release.yml` holds `contents: write` and runs only on a push to `main`.
- No ruleset requires an approval. "main: required checks" requires four checks and the merge queue, and organization admins can bypass it. Auto-merge is off. No self-hosted runner is registered.
