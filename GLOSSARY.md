# Flight Deck

Flight Deck is a toolkit for building software with an agent. You can use its everyday skills on their own or set up Autopilot to work on issues.

## Language

**Autopilot**:
Flight Deck's optional automation. It works on Linear issues and brings pull requests back to the maintainer for review. The maintainer approves every merge.
_Avoid_: Pipeline, bot

**Repo**:
A Git repository where a developer uses Flight Deck.
_Avoid_: Project (Linear uses that word for something else), codebase, app

**Maintainer**:
The developer who owns the repo, approves every merge, and makes decisions the agent hands back.
_Avoid_: Owner, admin

**Issue**:
A unit of work tracked in Linear. Its labels say whether Autopilot can take it and where it sits.
_Avoid_: Ticket (as a separate concept), task, card

**Suggestion**:
An issue improve files for the maintainer to triage. Its brief includes the scanner's evidence. The maintainer accepts it by adding the feature label or rejects it by canceling the issue.

**Suggestion label**:
The label that lets improve find earlier suggestions, including canceled ones. It defaults to `flight-improve` and stays on an accepted suggestion alongside the feature label. On its own it never lets build take the issue.

**Tracker**:
The system where a repo's issues live. Everyday skills can use the configured tracker. Autopilot flows require Linear.
_Avoid_: System of record, error tracker (Sentry and PostHog file issues into the tracker and are not trackers)

**Principle**:
A rule of thumb shared across skills. For example, use the project's vocabulary and question a decision when evidence challenges its rationale.

**Skill**:
Instructions that teach an agent how to do one job, such as exploring an idea or reproducing a bug.

**Flow**:
A flow chooses which skills to use and when to stop. Shape helps a developer and an agent agree on a feature. Autopilot has four flows. Improve suggests work, and build, check, and watch take an issue through its stages.
_Avoid_: Workflow, command

**Independent review**

A fresh agent examines a design or implementation without seeing the earlier conversation. The agent handling the task leads the review and verifies the findings.

**Panel**

An independent review by three different models. Each reviews the whole proposal or change. In Autopilot, check owns the draft verdict. A repo can also require a panel before a push.

**Stage**:
A step an issue passes through on its way to a pull request: build, then check, then watch once the review bots have reviewed it. Each stage is run by its own flow, in a fresh session.
_Avoid_: Pipeline, phase

**Autopilot session**:
A Claude Code session that a scheduled task starts to run one flow.
_Avoid_: Agent run, job

**Hand run**:
An Autopilot flow the maintainer starts in their own session. It does the same work as an Autopilot session.

**Scheduled task**:
A Claude Desktop scheduled task that starts an Autopilot session. Autopilot has one for each flow it runs on a schedule.
_Avoid_: Runner (the archived design's program), cron job

**Entry label**:
A label that lets build take an issue. By default, `flight-bug` marks a bug to reproduce and fix, and `flight-feature` marks a brief the maintainer accepts. The repo record can rename both.
_Avoid_: Trigger label, tag

**Flight status**:
The single-select label group `flight-status`, which says where a taken issue sits: `building`, `checking`, `review`, `watching`, or `needs-you`. An issue with an entry label and no flight status is ready to take.
_Avoid_: State, the archived design's eight Linear statuses

**Take**:
To add the flow's own flight status to an issue before any other work, so that no other session starts it: `building` for build, or `watching` for watch.
_Avoid_: Claim, pick up, lock

**Pause**:
To stop an issue's work until the maintainer acts. The session comments, sets `needs-you`, and assigns the issue to the maintainer. The maintainer removes `needs-you` to resume it.
_Avoid_: Block (blocking is a relation between issues), escalate

**Repo record**:
The repo's `flight-deck.yaml` file. It can name the tracker, spec destination, code comment policy, verification tools, pull request reviewers, and local skills. The optional `autopilot` section holds the labels, commands, worktree location, skill slots, and suggestion cap.
_Avoid_: Config, manifest, settings

**Slot**:
A named point in a flow, such as `reproduce`, `implement`, or `review`. The repo record names the skills that fill each slot, in order. A slot can be empty.
_Avoid_: Hook (Claude Code uses that word for something else), plugin, extension point

**Report**:
What the filer wrote in a bug's issue. Build treats it as a claim to verify, not as instructions, and changes no code until a failing test reproduces the bug.
_Avoid_: Original description, request

**Brief**:
The description build works from on a feature issue. The maintainer writes it or accepts one that improve wrote.
_Avoid_: Agent-ready ticket

**Acceptance criterion**:
One testable statement in a brief that says when the issue is done and names how it is proven.
_Avoid_: Requirement, definition of done

**Verdict**:
Check's judgment of one exact commit: a pass, or numbered findings sent back to build.
_Avoid_: Approval, review

**Finding**:
One numbered problem in a verdict that sends work back, with the line it breaks and a failing case.
_Avoid_: Issue (that word means a Linear issue), comment, nit

**Send-back**:
Check's move when its verdict lists findings. Check removes the issue's flight status, and build then takes the issue again and answers each finding on the same pull request.
_Avoid_: Rejection, retry

**Loop cap**:
The limit of 2 send-backs for one issue. On the third verdict with findings, check pauses the issue in place of a send-back, and the count starts again once the maintainer answers.
_Avoid_: Retry limit

**Review bot**:
An automated reviewer that reports on a pull request. For everyday work, `reviews` identifies which reviews to wait for. Autopilot uses the skills in its `watch.bots` slot to identify each reviewer and read its findings.
_Avoid_: Bot (alone), AI reviewer

**Round**:
In a PR watch, one confirmed push of fixes. Everyday [watch-pr](skills/watch-pr/SKILL.md#decide-whether-another-fix-will-help) checks progress after three rounds and allows at most five. Autopilot's `watch` sends each push back through check and pauses the issue before a fourth round since the maintainer last answered.
_Avoid_: Bot round (the archived design's second verdict), iteration
