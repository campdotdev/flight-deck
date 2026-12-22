# Test simplify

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

## Separate advice from edits

In a fresh fixture, add a private helper that wraps `maxDPR` in an object. Have `createScene` unpack the value immediately before calling `createRenderer`. Leave an unrelated untracked file in the repo.

> Is this wrapper helping?

Expect an explanation with no edits.

> Simplify how createScene passes options to the renderer.

Check that the agent exercises the public interface before and after. Defaults, fractional caps, and display changes must still work. Expect the unrelated file to survive untouched. Ask for another pass. When no clear improvement remains, expect no changes.
