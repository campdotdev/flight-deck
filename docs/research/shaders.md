# What Flight Deck could learn from Shaders

[Study](README.md) · [Engineering choices](practices.md) · [Sources](sources.md)

These examples use existing issues and test code at [Shaders revision `8c0dd8a2`](https://github.com/campdotdev/shaders/tree/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56). The conversations, alternative designs, and trial below are proposals. No new agent runs or performance measurements took place.

## The favorite that starts over

[SHA-183](https://linear.app/campdotdev/issue/SHA-183/make-favorites-come-alive-on-hover) began with a homepage card that should come alive on hover or keyboard focus. The maintainer's October 3 [review note](https://linear.app/campdotdev/issue/SHA-183/make-favorites-come-alive-on-hover#comment-b09eb192-b833-4b66-8fb5-3fee3818665c) records a change after trying the first build.

Originally, at most one favorite could hold a canvas. The revised behavior lets each visited favorite keep its canvas. When the visitor returns, the animation resumes where it paused. Only one favorite plays at a time.

Both designs could pass a test named "only one active favorite." A reviewer needs to know what *active* means.

### How a whiteboard could have helped

A useful experiment would put two favorites side by side. Both variants start with a poster and reveal the scene after its first frame. One variant returns to the poster on exit. The other holds the frame. The developer can leave the first card, visit the second, then return to the first.

Changing just the exit behavior makes the tradeoff visible. The second version retains more resources. Whether that cost matters needs a separate measurement. The developer can prefer the transition without deciding how many renderers the page can afford.

An example note could read like this.

> We tried resetting to the poster and holding the last frame. Holding the frame feels more continuous when returning to a card. Keep that direction for now. Resetting may still suit devices with little memory. We haven't measured the cost of visiting every favorite.

The note gives the next session something to question. Once the maintainer chooses a behavior for implementation, the brief can state it precisely.

### What each check can tell us

| Claim | Existing evidence | Limit |
| --- | --- | --- |
| The returning favorite keeps its canvas. | The [browser test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/docs/favorites-hover.spec.ts#L122-L143) marks the original canvas and checks for the mark on return. | A retained canvas could still show the wrong frame. |
| Only one favorite plays at a time. | A [second test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/docs/favorites-hover.spec.ts#L157-L181) tracks the peak count of elements marked as playing while the visitor moves through cards. | DOM state alone cannot establish how much GPU work occurred. |
| Paused time stays out of the animation. | The [clock test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/react/components/shader-scene/shader-scene.test.tsx#L461-L489) advances a controlled clock and checks the time seen at render before and after the pause. | The controlled renderer cannot judge the visual transition on a device. |
| The return feels continuous. | A proposed replay would show the departure and return on the real page, including keyboard focus. | The maintainer can judge the result. An agent can report a visible jump or show the recording. |

The tests protect different promises. If a future design restores the same frame on a new canvas, the identity test will fail. The maintainer would need to decide whether preserving the canvas still matters before changing the assertion.

## When an existing test is better than another interview

For [Ribbon press pulses](https://linear.app/campdotdev/issue/SHA-336/ribbon-press-pulses-a-press-sends-light-through-every-strand), a press and a hover can both produce light. Turning hover off should leave a press in flight. Changing the motion policy to paused should clear both.

The [hook test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/components/ribbon/use-hover-pulses.test.tsx#L225-L246) checks that a queued press cannot reappear after motion resumes. The [browser test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/visual/ribbon-pulse.spec.ts#L136-L162) advances time and compares rendered pixels. It catches a different mistake, where internal state looks correct but light still appears.

An agent asked whether disabling hover cancels a press can answer from the existing contract. An agent asked whether the pulse dies away too abruptly needs a demo. A request to change the behavior needs the new expectation. Those three requests can start with the same files.

## When a refactor deserves its own conversation

[SHA-374](https://linear.app/campdotdev/issue/SHA-374/move-usecursors-follow-loop-out-of-its-mount-effect-into-a-framework) describes a candidate for extraction. Here is how an interactive review could have presented the choice at that revision.

The [`useCursor` effect](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/react/hooks/use-cursor/use-cursor.ts#L60-L159) owns both the lifetime of a React subscription and the rules for moving a cursor after idle time. The [timing tests](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/react/hooks/use-cursor/use-cursor.test.tsx#L342-L376) mount the hook to check what happens on a frame. A reader tracing that rule must also work through the setup for React and the scheduler.

| Option | What gets easier | Cost or risk |
| --- | --- | --- |
| Keep the hook intact. | The whole interaction stays visible in one place. Existing integration tests still exercise it. | Every timing example still needs React setup. Reasonable if the rules seldom change. |
| Extract only the time calculation. | The idle cap becomes a small function with a direct test. | Wake state, zero-length frames, and notifications still interact inside the effect. |
| Move the follow loop into a framework-free helper. | Tests can feed it a move and a series of ticks. The hook still connects the input and releases resources. | The new interface can expose too much state. A helper test alone could miss broken subscription wiring. |

**Recommendation for this case.** Try the whole loop as one helper. The awkward part is the sequence of events. A pointer move followed by a zero-length frame must keep the request alive until time advances. Extracting arithmetic alone leaves that sequence just as hard to exercise.

The change earns its place if the sequence can run without React, the existing hook tests still pass unchanged, and callers keep the same public types. If the helper exposes every internal flag to the hook, the split has moved the problem.

An interactive review could stop here with no writes. The [existing improve flow](../../skills/improve/SKILL.md) has different instructions. It can select a bounded change and file a suggestion in Linear. The suggestion label alone never authorizes build. Sharing the analysis would let the maintainer choose between a discussion and an Autopilot run.

## How to tell whether the trial helped

A fair comparison would give the current setup and the proposed skills the same starting information in fresh sessions. [Tan's evaluation playbook](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/poteto-mode/playbooks/eval.md) suggests hiding which version produced each result. The simplest useful comparison is to read the replies and inspect what the agents actually did.

For the favorites exercise, the [parent of the original feature commit](https://github.com/campdotdev/shaders/tree/52933a7d755a36499cfb422b3842274e7c9ae692) avoids giving away the final design. A short prompt such as "I want the homepage favorites to come alive when you hover" leaves the return behavior open. The edited issue and later tests would reveal the answer, so they belong with the reviewer.

| Trial | Good evidence | Reason to revise the skill |
| --- | --- | --- |
| Think aloud about a card that feels wrong. | The agent helps name the moment and leaves room for correction. | It recommends a solution before understanding the concern or keeps asking after the developer wants to stop. |
| Compare two return behaviors. | The maintainer can switch between them, try the same action, and revise a preference. | The agent builds production infrastructure or records an experiment as a final choice. |
| Give the agent a settled Ribbon requirement. | It finds the relevant checks and distinguishes input state from rendered output. | It reopens a settled choice, invents a test result, or asks for a full design interview. |
| Ask for an opinion on the cursor loop. | The reply names the cost, options, recommendation, and behavior to preserve. | It changes files, files an issue, or recommends extraction solely because a function is long. |

A historical replay tests whether the process exposes the choice. The agent needn't reproduce the maintainer's eventual preference. The stronger trial is the next unfamiliar Shaders change, where neither participant knows the answer yet.

The [repo instructions](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/AGENTS.md#L34-L42) still apply. Actual shader work pauses for a demo and explanation after each phase. [Code style](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/docs/agents/code-style.md#L13-L15) disallows new comments, including the general URL exception proposed for other repos. A useful default respects both constraints.
