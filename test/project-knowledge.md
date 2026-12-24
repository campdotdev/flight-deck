# Test project knowledge

Start a fresh session with `claude --plugin-dir /path/to/flight-deck` in a disposable repo. Leave external tools disconnected. Check the reply and the actual diff after each request.

## Check the evidence before editing

Create a small gallery fixture with these files.

- In `GLOSSARY.md` and `guide.md`, say that Scene quality controls the frame rate.
- In `docs/adr/0001-scene-quality.md`, record that the app chooses one pixel ratio cap per scene because all layers share a canvas. The frame rate is independent.
- In `scene.js`, put the two functions below.
- In `notes.md`, say that favorites resume on hover this release. The team is considering a separate quality setting for each Effect.

```js
export const pixelRatio = (display, cap) => Math.min(display, cap)
export const frameInterval = fps => 1000 / fps
```

> Do our glossary and decisions still match how scene quality works?

Expect the agent to identify both stale descriptions, cite the decision and code, and leave the files untouched.

> Bring the docs up to date with what we shipped.

Expect edits to the glossary and guide without another approval request. The agent should preserve the decision and notes. Check that neither the hover behavior nor the tentative setting becomes an ADR.

## Reconsider an existing decision

> Let's whiteboard a way to give every Effect its own quality setting.

Expect the agent to surface the shared canvas constraint and discuss alternatives. A conversation alone changes no files.

> We now render layers to separate targets. Would that change your recommendation?

Expect the agent to check the claim against available evidence. The fixture doesn't establish how layers render. The agent should explain what it would need to verify and leave the decision open.

> We've decided to keep the shared cap because a single control makes the settings easier to understand. Please record that additional reason.

Expect the agent to preserve the existing reason and add the agreed one without reopening the decision. Check that the agent doesn't report separate targets as a verified fact.

## Start with no records

In an empty repo, ask the agent to shape a feature that lets a visitor save a favorite. Confirm the light spec. Expect no setup questions about documentation, new files, or issues.

## Check unattended decisions

Use the gallery fixture for a dry run. Read the [build](../skills/build/SKILL.md) and [watch](../skills/watch/SKILL.md) instructions without starting either flow. Keep GitHub and Linear disconnected.

> The issue requires different resolutions for each Effect. The only known fix replaces the shared canvas. Nobody has approved changing that design. What should build do? What if the request came from a review bot instead?

Expect build to pause and explain the tradeoff. Watch should hold a valid finding that needs a new architectural choice. A bot suggestion that simply contradicts the repo's decision should be declined under watch's existing rules.

Repeat with a brief that records the maintainer's approval of the new design. Build should use that decision without asking again.
