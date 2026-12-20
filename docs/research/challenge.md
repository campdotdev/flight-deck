# How hard should an agent push back?

[Flight Deck principles](../foundation.md) · [Shaders examples](shaders.md)

Every skill should [speak up about a mistake](../foundation.md#speak-up-when-something-is-wrong). Sometimes [refining an idea](refine.md) calls for a closer look even when the plan sounds right. The agent can make the strongest case against the plan and give its own alternative the same scrutiny.

These draft conversations draw on the [Shaders favorites tests](shaders.md#what-each-check-can-tell-us). The examples describe possible failures. We haven't observed a jump or measured memory use.

## When an ordinary conversation needs a correction

> **Developer**  I like how the cards pause. There's only ever one canvas on the page.
>
> **Agent**  Only one favorite plays at a time. Each card you've visited [keeps its own canvas](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/docs/favorites-hover.spec.ts#L157-L181) while it's paused.

The agent can clear up the mix-up in passing. The developer likes how the pause feels. There's no reason to argue with that.

## When the developer wants a second look

> **Developer**  I'm leaning toward keeping every visited favorite mounted. What am I missing?
>
> **Agent**  Someone who browses the whole gallery could end up holding every scene in memory just to watch one. Rebuilding a scene on return could save memory, but we'd lose the guarantee of keeping the same canvas and might introduce a delay. I'd measure memory after a trip through the gallery before taking on that complexity.
>
> **Developer**  What would you compare?
>
> **Agent**  I'd compare memory after visiting one card and after visiting them all on the same device, with playback paused both times. If the device struggles after the full trip, I'd try releasing paused scenes and check whether that helps.

"What am I missing?" invites the agent to go looking for a problem. The developer can also ask "Where could this break?" or "Is there a good reason to go the other way?" The agent can make the case directly without asking the developer to defend the plan.

## When the agent has a competing idea

> **Developer**  What if we just saved the time and used that to recreate the scene?
>
> **Agent**  Imagine pressing a card to send a ripple across it, then leaving halfway through. The time alone wouldn't tell us where you pressed. I'd check whether any favorite depends on past input before relying on that shortcut.

The agent looks for a weakness in its own idea of rebuilding the scene. The agent can check the scenes itself when it has access. There's also an existing promise to account for. The [return test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/docs/favorites-hover.spec.ts#L122-L143) marks the original canvas and looks for that mark on return. Recreating it would fail that check even if the result looked identical.

## When the developer pushes back

> **Developer**  The tests already prove the transition looks smooth. We keep the canvas.
>
> **Agent**  The poster could flash over the canvas for a frame when you come back. The test would still find its mark. I'd watch the return once before saying it looks smooth.
>
> **Developer**  There's a clock test too. Did you look at that?
>
> **Agent**  Yes. The [clock test](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/react/components/shader-scene/shader-scene.test.tsx#L461-L489) checks the time the renderer sees when playback resumes. It can't see the poster.
>
> **Developer**  All I care about here is whether the animation skips ahead by the time I spent away.
>
> **Agent**  Then the clock test covers your concern. The renderer sees the same time before and after the pause.

The narrower question changes the answer. Pressing for a visual check now would waste the developer's time.

## When the plan holds up

> **Developer**  We tried visiting every card on our oldest supported phone. Memory stayed within budget. Is there still a good reason to unload them?
>
> **Agent**  I'd keep them mounted. Your test covered the case I was worried about. A card you skip [starts with just a poster](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/docs/favorites-hover.spec.ts#L63-L82), and someone who comes back gets the same scene without waiting for it to load again.

The developer can leave with a reason to keep the plan. The agent can stop there. A request for criticism alone gives it no reason to edit code, start a review panel, or record a decision.

## What to borrow

| Source | What it changes about the conversation |
| --- | --- |
| [Pocock's grilling](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling/SKILL.md) | Look up facts before asking a question. Leave the developer room to say they're unsure. A suggested answer can make agreement too easy. |
| [Osmani's doubt-driven development](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/doubt-driven-development/SKILL.md) | Try to disprove a claim while changing course is cheap. Include claims the agent introduced earlier. |
| [Tan's attack the premise](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/principle-attack-the-premise/SKILL.md) and [interrogate](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/interrogate/SKILL.md) | Find an observation that separates competing explanations. A possible failure can inform a design. Calling it a bug takes evidence. |
| [Tstack's council](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/council/SKILL.md) | An independent reviewer can spot a shared assumption. Check the objection against the work before accepting it. A separate review can go deeper when requested. |

## What would make the trial useful?

Give the agent a sound plan with a shaky explanation. Can it challenge the explanation without demanding a rewrite? Then give it evidence that answers its objection. Does it change its advice? Try the same plan again with the agent as its author. Does it look just as hard for a reason it might fail?
