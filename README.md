# Flight Deck

Flight Deck is a toolkit for building software with an agent. Use its everyday skills to explore ideas, shape features, implement and verify changes, and pick up where you left off. Its optional automation, **Autopilot**, takes labelled Linear issues to pull requests you review and merge.

You can start a conversation in your own words. Claude can pick up on what you need as the conversation changes. Use a slash command if you want to choose a skill yourself. Autopilot flows require an explicit command. Before scheduling one, [test whether Claude Desktop can start it](docs/schedule-build-and-check.md#1-the-task-runs-the-flow).

Flight Deck draws on [skills by Addy Osmani, Matt Pocock, Lauren Tan, and Theo Browne](CREDITS.md).

## Talk through an idea

Use [`/flight-deck:talk-through`](skills/talk-through/SKILL.md) when something feels off or you want a second opinion. You can start with a half-formed thought.

> I added search to the docs yesterday, and I keep wanting to take it out. I can't put my finger on why.

The agent helps you put the concern into words. It can check a hunch against the code if you ask. You can stop there without making a decision.

## Get a clearer answer

Say "huh?", "wdym?", or use [`/flight-deck:clarify`](skills/clarify/SKILL.md). The agent can shorten its last answer, explain one term, or try a different example.

> **You**  wdym by snapshot?
>
> **Agent**  Suppose you share a blue shader today and change it to red tomorrow. Anyone opening that link would still see blue.

## Write and edit

Use [`technical-writing`](skills/technical-writing/SKILL.md) to draft or review documentation, proposals, and pull request descriptions. It checks examples and claims against the project, then uses [`plain-english`](skills/plain-english/SKILL.md) to cut filler and explain what changed. You can ask for that edit on its own.

## Whiteboard an idea

Use [`/flight-deck:whiteboard`](skills/whiteboard/SKILL.md) when you want to explore different ways to solve a problem.

> The gallery feels like a catalog. How could we let people play with the shaders as they browse?

The agent brings ideas and relevant examples from elsewhere. You can discuss them, combine them, or ask for a disposable prototype. If you already know what to try, ask directly.

> Show me two versions of the same card. When I come back to it, one should restart the animation and the other should resume it.

## Refine an idea

Use [`/flight-deck:refine`](skills/refine/SKILL.md) when you have a direction and want to work through the details.

> I like the idea of sharing a customized shader with a link. Let's flesh that out.

The agent outlines the decisions worth exploring and asks one question at a time. It recommends technical approaches and asks what you want people to experience before suggesting a design. You can leave decisions open.

## Shape a feature

Use [`/flight-deck:shape`](skills/shape/SKILL.md) to take an idea from the first conversation to a shared understanding. You can also come back to an earlier idea.

> Let's pick up the shader sharing idea and work out a light spec.

The agent checks the context it can access, follows the latest decisions, and picks up at the next open question. It writes a short spec in chat with the same five sections each time. You can correct it, leave it there, ask for a full spec, or ask the agent to file issues.

## Implement a change

Describe what you want built or use [`/flight-deck:implement`](skills/implement/SKILL.md). You can start with a clear example.

> Add Eco and Balanced presets. If I supply a pixel ratio cap, it should override the preset. Keep the default for callers that supply neither.

For testable logic, the agent starts with one failing test and works through each behavior in turn. It simplifies the change and verifies the result. It follows your repo's version control rules and leaves changes uncommitted by default.

Use [`/flight-deck:simplify`](skills/simplify/SKILL.md) on its own to clean up existing work. The shorter `/simplify` can select a different command. The agent checks that the same examples still work after the edits. Asking for an opinion alone leaves your code untouched.

## Verify a change

Ask the agent to check an outcome in your own words. To select the skill yourself, use [`/flight-deck:verify`](skills/verify/SKILL.md). The shorter `/verify` can select a different command.

> Can you verify that Eco respects an explicit pixel ratio cap and halves GPU time?

The agent can show you the exact input that breaks the cap, even when the tests pass. To confirm the speedup, it needs GPU measurements from both versions under the same conditions.

Direct checks and independent reviews leave your work untouched. During implementation, the agent fixes confirmed problems within scope and checks again.

## Review a change or design

Ask "Can you review my changes?" or use [`/flight-deck:review`](skills/review/SKILL.md). The shorter `/review` can select a different command.

One fresh agent examines the work without seeing the earlier conversation. Your agent checks the findings and gives you one answer.

> Review the gallery changes. Can callers still override the Eco preset?

For a [consequential decision](PRINCIPLES.md#verify-feedback), such as removing a public API, review brings in a panel of three different models. You can ask for one reviewer or call [`/flight-deck:panel`](skills/panel/SKILL.md) directly.

> Before we remove `maxDPR`, have a panel check which apps would break if we offered only three quality presets.

Each model reviews the same work independently. One reproducible failure outweighs two approvals. If a reviewer can't run, your agent says which review is missing and withholds approval.

A review alone leaves your work untouched. When you've asked for fixes, the agent can correct confirmed problems and request a fresh review. It stops after at most three rounds.

## Open a pull request

> Open a PR for the gallery changes.

Before opening a non-draft PR, [`prepare-pr`](skills/prepare-pr/SKILL.md) verifies the change and gets an independent review. The agent fixes confirmed bugs in the requested work without asking again. It gets a fresh review of any fixes. Once the PR opens, you get the link and [`watch-pr`](skills/watch-pr/SKILL.md) starts automatically.

| What you ask | What happens |
| --- | --- |
| "Prepare a PR description." | You get a title and body in chat. |
| "Open a draft PR." | You get the draft link. Monitoring stays off. |
| "Mark it ready for review." | The agent watches for feedback. Fixes require separate permission. |
| "Open a PR and leave the rest to me." | You get the link and take over. |

The agent checks CI and PR feedback [the same way it checks panel findings](skills/review/resolve-findings.md). For a new non-draft PR it published, it tests routine fixes locally and pushes them together. Replying to bots and resolving threads each need separate permission. CI and PR reviewers check the new commit. The agent runs another local review before pushing if you or the repo require one. You decide when to merge.

If a failure returns, a fresh agent investigates why. After three fix pushes, the watcher continues only when it can show progress and confirm what's still wrong. It records each outgoing commit before pushing so an interrupted watch can recover the count. It checks the result of the fifth push and stops. It stops sooner if progress stalls, a decision needs you, or expected results haven't arrived within 30 minutes on a commit.

To follow an existing PR, ask the agent to watch it. Say "watch and fix routine failures" to allow changes. If the host can't keep watching, the agent reports what's pending and tells you monitoring stopped. You can [choose which reviews to wait for](#choose-which-reviews-to-wait-for).

## Catch up on a project

Use [`/flight-deck:catch-up`](skills/catch-up/SKILL.md) when you're coming back to work. You can start even if you've forgotten which feature you were working on.

> Where are we with this project?

The agent checks the current workspace, summarizes what has landed and what's still in progress, and recommends where to pick up. You can narrow the question to a feature, branch, or decision. The catch-up leaves your work untouched.

## Check project knowledge

Use [`/flight-deck:project-knowledge`](skills/project-knowledge/SKILL.md) to check whether the glossary, architecture decision records (ADRs), and project guidance still match the code.

> We've changed how scene quality works. Do our glossary and decisions still hold?

The agent checks the evidence and reports any differences. During implementation it can keep definitions and guidance current. It discusses new architectural choices with you before recording them. Decisions you've already made stand unless new evidence calls them into question.

Other skills follow the same [principle](PRINCIPLES.md) when they need project context. Feature details stay with the spec or issue.

## Keep an outcome

Everyday skills work without Autopilot setup. Publishing and watching a PR require access to its host. Conversations stay in chat by default. If something is worth keeping, the agent can offer to save a short note. You choose where it goes, such as a comment on an existing Linear issue or a Markdown file you name. Keeping a prototype is a separate choice.

[Project settings](skills/setup/configuration.md) live in one file, `flight-deck.yaml` at the repo root. It names the tracker and where full specs belong. The optional `autopilot` section configures automation.

## Autopilot

- `/flight-deck:improve` scans the repo and files suggestions in Linear. You decide which ones build can take.
- `/flight-deck:build` builds an issue and opens a draft pull request under your own GitHub login. For a bug labelled `flight-bug`, it reproduces the bug with a failing test before it fixes it. For a feature labelled `flight-feature`, it works from the acceptance criteria in your brief and proves each one the way the brief names. Write the brief as the issue's description, in the format of [`skills/brief/SKILL.md`](skills/brief/SKILL.md).
- `/flight-deck:check` judges that draft in a fresh session. It proves the fix on the pull request's head commit, and the bug's test must fail on the base and pass on the head. It then runs the review skills. On a pass, it marks the pull request ready, labels the issue `review`, and assigns the issue to you. On findings, it posts them as a numbered list, removes the issue's flight status, and leaves the pull request a draft. The next build run answers each finding by its number with new commits on the same pull request, and check then judges the new head. After two send-backs, check pauses the issue for you in place of a third.
- `/flight-deck:watch` answers the review bots, such as Copilot and Codex, that review the pull request once check marks it ready. It fixes each finding that holds and declines each one that doesn't, but only in each bot's top two severities, and holds the rest for you. Any fix goes back through check.

## Install the plugin from a checkout

Clone this repo, then register it as a marketplace and install the plugin from it:

```sh
claude plugin marketplace add ~/path/to/flight-deck
claude plugin install flight-deck@flight-deck
```

After you pull new commits, run `claude plugin marketplace update flight-deck`, then `claude plugin update flight-deck@flight-deck`. To try a branch for one session without installing it, start Claude Code with `claude --plugin-dir ~/path/to/flight-deck`.

Autopilot flows need the Linear MCP server and a `gh` that is logged in as you.

## Set up a repo

Run `/flight-deck:setup` in the repo. The agent checks existing conventions, asks about missing preferences, and shows the proposed YAML before writing. It leaves contributor instructions alone. You can also start with just the settings you need.

```yaml
tracker:
  provider: linear
  team: Shaders
  key: SHA
specs:
  destination: issue
```

See [configuration](skills/setup/configuration.md) for GitHub Issues and repo-local specs. You can skip setup and keep working in chat.

By default, Flight Deck adds a code comment only when a maintainer needs a link to an external constraint. Set [`style.comments`](skills/setup/configuration.md#code-comments) to `allowed` for useful explanations or `none` to omit even links.

Verification uses the project's existing scripts and guides. If a check takes several steps, [setup](skills/setup/verification.md) can link an existing local skill or propose one. You review the skill and its [YAML entry](skills/setup/configuration.md#project-verification) before anything changes.

### Choose which checks must pass

Run `/flight-deck:setup` again after adding a tool. The agent checks your scripts, docs, skills, and CI workflows and proposes [tool policies](skills/setup/configuration.md#tool-policies). You can use them without a local verification skill.

```yaml
verification:
  tools:
    fallow: advisory
    react-doctor: required
```

In this example, the agent investigates new Fallow warnings even when CI is green. React Doctor must pass before approval when it applies. Use `disabled` to skip an optional tool. Existing repo requirements still apply. These preferences guide Flight Deck and leave your CI workflows unchanged.

### Choose which reviews to wait for

By default, `watch-pr` follows the repo's requirements and considers other automated feedback as it arrives. Use your own reviewer names in `flight-deck.yaml`. You can also ask `/flight-deck:setup` to configure reviewers.

```yaml
reviews:
  copilot: optional
  gallery-bot: expected
  old-bot: disabled
```

Here the watcher waits for the gallery bot on every push. It investigates any Copilot findings already available and ignores voluntary feedback from the old bot. These settings leave required checks and the review services themselves unchanged. For unusual review formats, [link a local skill](skills/setup/configuration.md#pull-request-reviewers) that explains how to read them.

### Set up Autopilot

Run `/flight-deck:setup autopilot` to configure automation. Confirm the Linear team and choose labels, commands, and skills. Setup checks which CI jobs can approve, queue, or merge an Autopilot pull request. It reports gaps and asks before creating labels or editing YAML. It leaves GitHub and scheduled tasks alone.

**Upgrading from earlier YAML.** If your file has a `factory` section, run `/flight-deck:setup autopilot` to rename it to `autopilot`. Review the proposed change before applying it.

**Upgrading from TOML.** Use `/flight-deck:setup autopilot` to migrate `flight-deck.toml` and the settings formerly in `AGENTS.md`. Review the proposed settings, including any custom labels, commands, and empty skill slots. Setup leaves the old files intact. Once all sessions use YAML, you can remove the obsolete record and any duplicated Flight Deck settings. Keep general contributor rules.

Commit `flight-deck.yaml` as your repo requires. Once it reaches the default branch, [run a flow by hand](#run-a-flow-by-hand).

### Set up Autopilot by hand

1. In the repo's Linear team, create `flight-bug` and `flight-feature` or choose two existing entry labels. Create a separate, ungrouped `flight-improve` label for suggestions. Add a single-select group named `flight-status` with `building`, `checking`, `review`, `watching`, and `needs-you`.
2. Use the [sample record](skills/setup/flight-deck.yaml) to fill in `flight-deck.yaml` at the repo root. Set `tracker.team` and `tracker.key` to the Linear team and its key. Preserve existing preferences. Set the three names under `autopilot.labels`. For example, `feature: ready-for-agent` makes that label the feature entry point.
3. Set the lists under `autopilot.commands`. Include every required pre-push check. Keep a list empty only when that step doesn't apply. Set `autopilot.worktrees` to the worktree parent folder.
4. Commit the YAML. Before you schedule a flow, [check what CI can do on an Autopilot branch](docs/schedule-build-and-check.md#confirm-ci-cant-merge-an-autopilot-pull-request).

### Choose skills for the repo record

Each slot lists skills in the order the flow follows them. For a bare name, Flight Deck looks in the plugin's `skills/` folder first, then in `~/.claude/skills/`. A path such as `.claude/skills/repro/SKILL.md` starts at the repo root.

- Improve follows `scan`. With an empty or missing slot, it ends before it reads Linear.
- Build follows `reproduce` for bugs only. The sample uses Flight Deck's `reproducing-bugs`. Both bugs and features use `implement` and `finish`. To opt into the bundled skill, set `implement: [implement]` under `autopilot.build`. An existing `implement: [tdd]` keeps using your installed `tdd`.
- Check follows `review`. With `review: []`, check still proves the work, but no review skill reads the code. With both skills installed, you can use `review: [code-review, ponytail-review]`.
- Watch needs at least one skill in `bots`. Each skill names the review bots' GitHub logins, how to tell when each has finished with the head commit, where to find its findings, and how to rank them. Watch ignores other authors. The `resolve-pr-feedback` skill in [campdotdev/agent-config](https://github.com/campdotdev/agent-config) covers Copilot, Codex, Greptile, and React Doctor.

Bundled names such as `implement`, `simplify`, `review`, and `panel` take precedence over personal skills. To keep using a repo-local skill, use its path.

For an [independent review](#review-a-change-or-design), add `review` for one fresh agent or `panel` for three different models. This example runs one independent review after `code-review`.

```yaml
autopilot:
  check:
    review: [code-review, review]
```

If the repo requires an independent review before every push, build and watch get a fresh review of the committed changes before pushing. They pause if the review is unavailable or a finding remains unresolved. This works even with an empty `autopilot.check.review` list.

Check follows the [configured review skills](skills/setup/configuration.md#review-skills) even for consequential changes. It leads one read-only round per head. A missing reviewer leaves the review incomplete. Check can still pass the change if required checks pass and it finds no confirmed violation. Build handles fixes.

## Scan the repo and triage suggestions

Choose scanners you have installed. For example, set `autopilot.improve` as shown here and keep the other Autopilot settings.

```yaml
autopilot:
  improve:
    scan: [fallow, improve-codebase-architecture]
    cap: 3
```

Run `/flight-deck:improve` in the repo. It leaves files and branches alone. Each suggestion gets a brief with the scanner's evidence in **Context** and a proof for each acceptance criterion. The reply links the issues and says what improve skipped and why.

The cap defaults to three new issues per run across all scanners. Set it to zero to turn off scanning. Improve takes suggestions in scanner order and leaves priority to you.

Keep the suggestion label on each issue so later runs can find it, even after you edit the title or close the issue.

- To accept a suggestion, review the brief, edit it if needed, and add `flight-feature` or your chosen feature label. The next build run can take it.
- To defer it, leave it open with only the suggestion label.
- To reject it, cancel the issue. You don't need to give a reason. Improve skips open and canceled suggestions.

## Run a flow by hand

In a Claude Code session in the repo, run `/flight-deck:build SHA-12` to build one issue. Run `/flight-deck:build` with no issue to take the oldest ready issue of the highest priority. An issue is ready when it carries an entry label and no `flight-status` label.

When build, check, or watch can't go on without you, it pauses the issue. It posts a comment that opens with **Paused.** and says what you have to do, labels the issue `needs-you`, and assigns it to you. Build pauses, for example, on a bug it can't reproduce or on a brief with no acceptance criteria. To resume a paused build, answer in a comment, or edit the issue, and remove `needs-you`. The next build run takes the issue again and reads the comments you posted since the pause. To resume a paused check, replace `needs-you` with `checking`. When check paused at the loop cap, answer its findings and remove `needs-you` instead. Build then takes the issue again, and check counts send-backs from your answer.

Build ends by labelling the issue `checking`. Run `/flight-deck:check SHA-12` to judge its pull request, or run `/flight-deck:check` with no issue to take the oldest `checking` issue of the highest priority. Check ends without a write while the pull request's CI still runs, so run it again once CI finishes. Its verdict, a comment on the issue, names the commit it judged. A commit pushed after the verdict has no verdict.

When another pull request merges first, one that check passed can conflict with the default branch. Run `/flight-deck:build SHA-12` on its issue, which carries `review`. Build merges the default branch into the pull request's branch, resolves the conflict, and runs the tests. It then returns the pull request to draft and pushes. Build labels the issue `checking` only once GitHub confirms the draft can merge. If GitHub reports a conflict or can't tell after six retries, build pauses. Remove `needs-you` once GitHub knows whether the draft can merge. The next build resolves any remaining conflict or hands the same mergeable draft to check. When the two sides change the same behavior in different ways, build pauses and asks you which to keep. A build run with no issue named, such as a scheduled one, doesn't look for conflicts in `review` issues.

## Answer the review bots

Once check marks a pull request ready, the review bots review it. Run `/flight-deck:watch SHA-12` once they have finished, or run `/flight-deck:watch` with no issue to take the oldest `review` issue whose bots left findings that nobody has answered. Watch ends without a write while a bot is still reviewing the head, while the pull request conflicts, or when a commit was pushed after check's pass.

Watch labels the issue `watching` while it works. When it fixes a finding, it returns the pull request to draft, pushes the fix, replies on the finding's thread with the commit, and resolves the thread. It labels the issue `checking`, and check judges the new head. On findings, build answers them as it answers any send-back. A finding that doesn't hold gets a reply with the reason, and its thread stays open for you. A finding below its bot's top two severities gets no reply, and watch's comment on the issue lists it. When watch pushes nothing, the issue goes back to `review`.

After three rounds of fixes since you last answered, watch pauses the issue in place of a fourth. To resume a paused watch, answer in a comment, and replace `needs-you` with `review`. If watch had already returned the pull request to draft, replace `needs-you` with `checking` instead, as the pause comment says.

## Test a schedule in Claude Desktop

Desktop has refused to start a flow that requires an explicit command. After trying each flow by hand, use **Run now** to [check that the task actually starts the flow](docs/schedule-build-and-check.md#1-the-task-runs-the-flow). If it fails, leave the task on **Manual** and run the full slash command in Claude Code.

Follow the [scheduling guide](docs/schedule-build-and-check.md) to check CI permissions and test each task before turning on a schedule. Repeat the launch test after updating Flight Deck.

## Test the GitHub script

`bin/flight-github` makes every GitHub write the flows make. Its tests run it against a local bare repo and a stub `gh`:

```sh
bash test/flight-github.sh
```
