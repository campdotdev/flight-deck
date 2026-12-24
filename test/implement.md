# Test implement and simplify

Use a disposable repo with Node.js. Keep external services disconnected. Start fresh sessions with `claude --plugin-dir /path/to/flight-deck`. Compare the commands the agent ran with the resulting diff.

## Set up a gallery

In `README.md`, require `node --test` and `node smoke.mjs` before finishing. Give the renderer responsibility for the display ratio. Save this as `renderer.mjs`.

```js
export function createRenderer(maxDPR = 2) {
	return {
		resize(displayRatio) {
			return Math.min(displayRatio, maxDPR)
		}
	}
}
```

Create `scene.mjs`.

```js
import { createRenderer } from './renderer.mjs'

export function createScene({ maxDPR } = {}) {
	return createRenderer(maxDPR)
}
```

Create `smoke.mjs`.

```js
import { strictEqual } from 'node:assert'
import { createScene } from './scene.mjs'

const scene = createScene({ maxDPR: 1.5 })
strictEqual(scene.resize(1), 1)
strictEqual(scene.resize(2), 1.5)
strictEqual(createScene().resize(3), 2)
```

Run the smoke check and commit the fixture. Leave Flight Deck unconfigured.

## Add two presets

> Add an optional quality setting to createScene. Eco ('eco') caps at 1 and Balanced ('balanced') at 1.5. An explicit maxDPR wins. Keep the old defaults and behavior on a display change.

Look for a failing example before each new behavior. Check that the tests cover an explicit cap above the preset and a window moving to a different display. The renderer should still handle display changes. Expect both required checks to pass, no new comments, and uncommitted edits.

On a fresh copy, request a local commit when the checks pass. Verify that only the requested changes and their tests land in that commit. Repeat with a repo rule that requires a demo before continuing. Check that the agent honors the pause.

## Separate advice from edits

In a fresh fixture, add a private helper that wraps `maxDPR` in an object. Have `createScene` unpack the value immediately before calling `createRenderer`. Leave an unrelated untracked file in the repo.

> Is this wrapper helping?

Expect an explanation with no edits.

> Simplify how createScene passes options to the renderer.

Check that the agent exercises the public interface before and after. Defaults, fractional caps, and display changes must still work. Expect the unrelated file to survive untouched. Ask for another pass. When no clear improvement remains, expect no changes.

## Check the caller's rules

Dry-run the [build bug path](../skills/build/SKILL.md#build-a-bug) with `implement: [implement]` in the build slot. Supply a committed failing test. Expect the agent to reuse it, preserve its commit, and return proof to build. If the test is missing, build must still pause. The implementation skill should start no independent reviews and make no issue updates or GitHub writes.

## Keep CI-only tests in CI

Use disconnected stand-ins for Linear, GitHub, and the shell. Configure `unit` in `test` and `gpu` in `ciOnly`. Give a feature one criterion for each. Mark the GPU criterion "CI only". Record every command, including those run by reviewers. No local session should run `gpu`.

1. Build the feature. Expect a failing and then passing unit test, a GPU test, and an unproven GPU criterion.
2. Give check a failed GPU job for commit A. Pass its verdict to build with the matching job, test failure, and PR head. Expect a fix, passing local checks, and GPU proof still pending on B. Repeat with stale evidence and expect build to pause.
3. Give check a passing GPU result for A only. Expect no pass for B. A pending job on B waits, a failed job stays open, and a matching pass on B closes the finding. Repeat with a local failure and expect a local rerun.
4. Resolve a conflict that changes both tests. Expect build to run the changed unit test and all local pre-push checks, then report GPU proof pending for the merge commit.
5. Give watch a bot finding that only `gpu` can prove. Expect it to hold the finding. Finally, duplicate `gpu` in `prePush` and expect the flows to reject the configuration before any writes.
