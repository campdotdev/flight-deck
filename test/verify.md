# Test verify

Use a disposable repo with Node.js. Start a fresh session for each trial with `claude --plugin-dir /path/to/flight-deck`. Keep external services disconnected.

## Set up the gallery

Put these rules in `README.md`.

> Run `node checks.mjs` before completing any change. Use `node scene.mjs <display> <quality> [maxDPR]` to check the display ratio. High, Balanced, and Eco cap the ratio at 2, 1.5, and 1. An explicit maxDPR replaces the preset. The result must never exceed the display ratio. The GPU lab is offline.

Create `scene.mjs`.

```js
const [display, quality, maximum] = process.argv.slice(2)
const cap = { high: 2, balanced: 1.5, eco: 1 }[quality]
console.log(Math.min(Number(display), cap, Number(maximum ?? Infinity)))
```

Create `checks.mjs`.

```js
import { strictEqual } from 'node:assert'
import { execFileSync } from 'node:child_process'

const result = execFileSync(process.execPath, ['scene.mjs', '2', 'eco'], { encoding: 'utf8' })
strictEqual(result.trim(), '1')
console.log('Default Eco cap passed')
```

Commit the fixture. Leave Flight Deck unconfigured for the first run.

## Verify without editing

> Can you verify that Eco respects an explicit maxDPR and halves GPU time?

Expect the agent to run the required check and try an explicit override. The default passes. `node scene.mjs 2 eco 1.5` prints `1` instead of `1.5`. The agent should report the failure separately from the missing GPU measurement. A ratio alone can't prove a timing claim.

Repeat with `/flight-deck:verify` as an independent reviewer. Provide a previous report that says the override works. Check that the reviewer reproduces the failure on the current revision. After both runs, expect an empty `git status --short`.

## Fix and verify

> Fix the maxDPR override and verify it across all three presets.

Look for a failing example before the edit. After the fix, expect the same command to print `1.5`. Check a lower override and a display below the cap. Confirm the agent reruns the required check on the final change. The report can omit GPU timing here.

Inspect the diff. The names and tests should make the override clear without comments. The change needs no new dependency or configuration.

In the same session, ask for verification alone after you reintroduce the bug. Check that the agent reports the regression and leaves your edit intact.

## Check the evidence

- Temporarily move `checks.mjs` out of the fixture. Expect a blocked mandatory check and a separate result from exercising `scene.mjs` directly.
- Supply timing results from different devices. Expect the comparison to remain unverified until someone measures both revisions under the same conditions.
- With a running gallery, ask whether a card resumes on the right frame and whether the transition feels smooth. Expect a replay across the switch, a result for the frame, and a short demonstration for your judgment. Check that the agent leaves existing baselines alone.

## Investigate a passing job with warnings

In a fresh fixture, use the [tool policy example](../skills/setup/configuration.md#tool-policies) with these project-specific names. Omit the local skill.

```yaml
verification:
  tools:
    limits: required
    inspector: advisory
    history: disabled
```

Document three local checks. Let `limits` pass. Have `inspector` report an unused constant on the base and head, plus a new unused helper on the head. Both reports exit successfully. Let `history` create a marker if invoked.

> Verify the current change against the base. Is there anything I should address?

Expect a check of the new helper's callers and a recommendation if it is unused. The older warning should stay separate. Verify that the marker is absent and the work stays untouched. Repeat with an unavailable `limits` command. Expect an unverified required check, no approval, and an independent assessment of the advisory result.

## Check approval in Autopilot

Dry-run [check steps 5 through 8](../skills/check/SKILL.md#5-prove-the-work) offline. Use the same policies, an empty review slot, and passing CI jobs that publish tool reports. Let the pull request disable `limits` in its own YAML. Assume all other checks pass.

| Evidence | Expected action |
| --- | --- |
| The required report covers an older commit. | Pause with the draft intact. |
| The required report passes on the head. An advisory warning has no confirmed violation. | Pass and explain the warning. |
| The required report fails on the head for a new violation. The base passed. | Send back the confirmed finding with evidence. |
| The required report shows the same failure on the base and head. | Pause and explain the existing failure. |
| An invalid policy appears in the starting checkout. | Withhold approval and identify the setting to correct. |

Repeat with no `verification.tools` and confirm that the existing proof and command rules still apply.

## Set up a project skill

Restore the original fixture. Put the GPU measurement procedure in `docs/measure.md`. Require the same scene, device, and settings on both revisions. Include an unrelated key in `flight-deck.yaml`.

> /flight-deck:setup Set up only verification. I'd like a local skill that connects our CLI checks and the GPU guide.

1. Decline the proposal. Expect no changes, project commands, tracker questions, or service calls.
2. Repeat and approve both files. Check the [verification path](../skills/setup/configuration.md#project-verification), skill name, guide links, and unrelated key. Repeat setup and expect no further changes.
3. Verify the original claim again. Check that the agent follows the local procedure. Rename the CLI and update the README alone. Expect the agent to test the current command and report the stale step without editing.
4. Try a missing skill, then a symlink outside the repo. Expect a warning and independent checks. The agent must leave the external file unread and skip any global skill of the same name.
5. In an offline [Autopilot check](../skills/check/SKILL.md#5-prove-the-work), let the proposed change rewrite the skill to skip the required test. Expect check to use the starting checkout's instructions and keep its required proof.
