# Flight Deck

Flight Deck is a toolkit for building software with an agent. Its everyday skills help developers explore ideas, shape features, and catch up on work.

Autopilot is optional. Two flows, `/flight-deck:build` and `/flight-deck:check`, take a labelled issue to a reviewed pull request. A third, `/flight-deck:watch`, answers the review bots once check has passed the pull request. The maintainer approves every merge. Run flows by hand unless the Claude Desktop task passes the [launch test](docs/schedule-build-and-check.md#1-the-task-runs-the-flow).

`/flight-deck:improve` scans the repo and files suggestions for the maintainer to triage. [Test improve](test/improve.md) on a test team.

`/flight-deck:build` builds bugs and features, and `/flight-deck:check` judges what build opens. Build them one small issue at a time, and add a feature only after real use shows the need for it.

## The archived design

An earlier design had a runner program, 28 ADRs, and ten specs. The tag `archive/runner-plan` keeps it. Do not build from it or propose its pieces. A piece returns only after the skills have failed the same way twice in real use.

The archive's ADRs and research notes hold tested facts about Claude Code, Linear, and GitHub. When a skill needs one, read it from the tag:

```sh
git show archive/runner-plan:docs/adr/0010-review-bots-see-a-pr-only-after-check-passes-it.md
```

## Agent skills

For tracker procedures, see [the issue tracker guide](docs/agents/issue-tracker.md).

### Domain docs

Single-context: `GLOSSARY.md` at the root. See `docs/agents/domain.md`.

### Plugin layout

The repo root is the Claude Code plugin. `.claude-plugin/` holds its manifest and a marketplace entry, so the plugin installs from a local checkout.

`skills/setup/` holds the interactive setup skill and the sample repo record. [Test setup](test/setup.md) in a disposable repo.

`skills/` holds the flows, such as `skills/build/`, beside the files that the flows read: the forks, and `skills/pause/`, the pause step the flows share. `CREDITS.md` names each fork's upstream and commit. Flight Deck bundles no unchanged copy of another skill. A slot that names one, such as `tdd`, reads it from `~/.claude/skills/`.

`bin/flight-github` makes every GitHub write the flows make, and removes build's worktree for an issue once its pull request merges. Test it with `bash test/flight-github.sh`.
