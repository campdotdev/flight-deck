# Flight Deck

Flight Deck takes a labelled Linear issue on your repo to a pull request that you review and merge. It ships as a Claude Code plugin with three flows:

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

The flows need the Linear MCP server and a `gh` that is logged in as you.

## Set up a repo

1. In the repo's Linear team, add the labels `flight-bug` and `flight-feature`. Then add a single-select label group named `flight-status` with the labels `building`, `checking`, `review`, `watching`, and `needs-you`.
2. Commit a repo record named `flight-deck.toml` at the repo root:

	```toml
	[labels]
	bug = "flight-bug"
	feature = "flight-feature"

	[build]
	reproduce = ["reproducing-bugs"]
	implement = []
	finish = []

	[check]
	review = []

	[watch]
	bots = []
	```

	`[labels]` names the entry labels. To use labels your team already has, rename them here. With `feature = "ready-for-agent"`, build takes issues labelled `ready-for-agent` and leaves `flight-feature` issues alone. Add the labels you name in step 1 instead of the defaults.

	Build follows `reproduce` for bugs only, and `implement` and `finish` for bugs and features. A bare name in a slot is one of Flight Deck's own skills in this repo's `skills/` folder, such as `reproducing-bugs`. Any other bare name, such as `tdd`, is a skill installed on your machine in `~/.claude/skills/`. A path, such as `.claude/skills/repro/SKILL.md`, is a skill in the repo itself.

	The record above fills only `reproduce`, with `reproducing-bugs`, Flight Deck's own fork for build. Fill the other slots with skills you have, such as `tdd` for `implement`, or `code-review` and `ponytail-review` for `review`. An empty slot means nothing to follow. With an empty `review` slot, check still proves the work, but no review skill reads the code, and the verdict says so.

	Watch reads the review bots through the `bots` slot, and never runs with it empty. Each skill there says, for each bot it knows: its GitHub logins, how to tell that the bot has finished with the head commit, where its findings appear, and how it ranks them. Watch follows those skills only to read, and makes every write itself. Watch ignores every author that those skills don't name. `resolve-pr-feedback` in [campdotdev/agent-config](https://github.com/campdotdev/agent-config) is one such skill, for Copilot, Codex, Greptile, and React Doctor.
3. Name the repo's Linear team and its install, test, and typecheck commands in its `AGENTS.md`. If the repo keeps worktrees in a set folder, name that folder in `AGENTS.md` or in a doc it points at.

## Run a flow by hand

In a Claude Code session in the repo, run `/flight-deck:build SHA-12` to build one issue. Run `/flight-deck:build` with no issue to take the oldest ready issue of the highest priority. An issue is ready when it carries an entry label and no `flight-status` label.

When a flow can't go on without you, it pauses the issue. It posts a comment that opens with **Paused.** and says what you have to do, labels the issue `needs-you`, and assigns it to you. Build pauses, for example, on a bug it can't reproduce or on a brief with no acceptance criteria. To resume a paused build, answer in a comment, or edit the issue, and remove `needs-you`. The next build run takes the issue again and reads the comments you posted since the pause. To resume a paused check, replace `needs-you` with `checking`. When check paused at the loop cap, answer its findings and remove `needs-you` instead. Build then takes the issue again, and check counts send-backs from your answer.

Build ends by labelling the issue `checking`. Run `/flight-deck:check SHA-12` to judge its pull request, or run `/flight-deck:check` with no issue to take the oldest `checking` issue of the highest priority. Check ends without a write while the pull request's CI still runs, so run it again once CI finishes. Its verdict, a comment on the issue, names the commit it judged. A commit pushed after the verdict has no verdict.

When another pull request merges first, one that check passed can conflict with the default branch. Run `/flight-deck:build SHA-12` on its issue, which carries `review`. Build merges the default branch into the pull request's branch, resolves the conflict, and runs the tests. It then returns the pull request to draft and pushes. Build labels the issue `checking` only once GitHub confirms the draft can merge. If GitHub reports a conflict or can't tell after six retries, build pauses. Remove `needs-you` once GitHub knows whether the draft can merge. The next build resolves any remaining conflict or hands the same mergeable draft to check. When the two sides change the same behavior in different ways, build pauses and asks you which to keep. A build run with no issue named, such as a scheduled one, doesn't look for conflicts in `review` issues.

## Answer the review bots

Once check marks a pull request ready, the review bots review it. Run `/flight-deck:watch SHA-12` once they have finished, or run `/flight-deck:watch` with no issue to take the oldest `review` issue whose bots left findings that nobody has answered. Watch ends without a write while a bot is still reviewing the head, while the pull request conflicts, or when a commit was pushed after check's pass.

Watch labels the issue `watching` while it works. When it fixes a finding, it returns the pull request to draft, pushes the fix, replies on the finding's thread with the commit, and resolves the thread. It labels the issue `checking`, and check judges the new head. On findings, build answers them as it answers any send-back. A finding that doesn't hold gets a reply with the reason, and its thread stays open for you. A finding below its bot's top two severities gets no reply, and watch's comment on the issue lists it. When watch pushes nothing, the issue goes back to `review`.

After three rounds of fixes since you last answered, watch pauses the issue in place of a fourth. To resume a paused watch, answer in a comment, and replace `needs-you` with `review`. If watch had already returned the pull request to draft, replace `needs-you` with `checking` instead, as the pause comment says.

## Run the flows on a schedule

Once the hand runs go the way you expect, two Claude Desktop scheduled tasks can run build and check every hour, and a third can run watch. [How to schedule build and check](docs/schedule-build-and-check.md) walks through creating them and the first-run tests.

## Test the GitHub script

`bin/flight-github` makes every GitHub write the flows make. Its tests run it against a local bare repo and a stub `gh`:

```sh
bash test/flight-github.sh
```
