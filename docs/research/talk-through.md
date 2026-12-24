# What a good `talk-through` conversation sounds like

[Flight Deck principles](../foundation.md) · [Engineering choices](practices.md#which-question-is-worth-asking)

Sometimes you know enough to feel uneasy about a change but can't say why. A useful coworker can help you find the words. Sometimes you already have the words and want an honest second opinion.

These invented conversations try out both roles. They use the [Shaders favorites](shaders.md#the-favorite-that-starts-over) as a familiar setting. The examples are drafts for discussion.

## When the developer is still finding the problem

The maintainer prefers a collaborative opening. Invite the developer to walk through the experience together. If they've already described it, pick up where they left off.

> **Developer**  Something about these cards feels off. Maybe I'm overthinking it.
>
> **Agent**  Let's talk it through. Walk me through what happens when you interact with them.
>
> **Developer**  Moving across a few favorites. Going back to the first one feels weird.
>
> **Agent**  What did you expect to see when you went back?
>
> **Developer**  Oh. I wanted to pick up where I left off. It feels like the card forgot I was there.
>
> **Agent**  "The card forgot I was there" gets at it. You wanted it to remember where you left off.

The developer found the words. Another question about how to implement pause would change the subject.

## When the agent guessed wrong

> **Developer**  Going back to the first card feels weird.
>
> **Agent**  I wonder if you're seeing the animation restart.
>
> **Developer**  No, restarting is fine. It's that flash just before it starts.
>
> **Agent**  What do you see in that flash?
>
> **Developer**  The colors wash out for a split second. That's all I was trying to put my finger on.
>
> **Agent**  Got it. The colors briefly wash out as the poster gives way to the animation.

A guess can help someone react. The risk is that the agent sticks to its guess even after the developer corrects it. Here the cause of the flash is still unknown.

## When the agent spots an assumption

The maintainer prefers gentle pushback. Name the specific uncertainty and leave room for the idea to work.

> **Developer**  I think we should just keep every canvas mounted. They're paused anyway, so there shouldn't be much overhead.
>
> **Agent**  That could work. The one thing I'd want to understand is how much memory those paused canvases retain.

The agent raises the concern without asking the developer to guess what might go wrong. The cost is still unknown.

## When an explanation would help

> **Developer**  Yeah, I guess that makes sense. I'm not really sure how GPU memory works, though.
>
> **Agent**  Think of pausing a video. The picture stops moving, but the player can keep data ready for when you hit play. A shader can do that too. I can check how Three.js frees that memory and what our cards actually do when you leave them.

The maintainer prefers a brief explanation followed by a concrete offer. The analogy gives the developer enough context to decide whether the investigation is worth pursuing. If they take up the offer, the reply can stay short.

> **Developer**  Let's check.
>
> **Agent**  In Shaders, leaving a card pauses the animation. The scene keeps its renderer until cleanup. We'd need to measure memory after visiting several cards to know how much that costs.

The [Three.js cleanup guide](https://github.com/mrdoob/three.js/blob/r170/manual/en/cleanup.html#L37-L46) explains how an app releases resources such as textures. In the Shaders revision used here, the [pause watcher](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/runtime/pause-watcher/pause-watcher.ts#L18-L32) stops the frame scheduler. [Scene cleanup](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/packages/shaders/src/react/components/shader-scene/shader-scene.tsx#L185-L201) disposes of the renderer. Neither source measures memory use.

## When the developer wants a second opinion

> **Developer**  Maybe we need to keep every canvas around. Am I making this too complicated?
>
> **Agent**  I'd try keeping the ones you've visited. That lets you see how resuming feels. I'd wait to make it a requirement until we know what it costs after you've visited every card.

The agent gives a view when asked. It also separates a preference about the experience from a claim someone could measure. The conversation gives the developer a next step without starting the experiment.

## When agreement hides uncertainty

> **Developer**  Sure, I guess. I don't really understand why we need to keep the canvas.
>
> **Agent**  We might not need to. Think of pausing a video. We could leave the player open, or remember the timestamp and reopen it later. The question is whether we can recreate this scene from a saved position.
>
> **Developer**  That helps. Let's leave it there.
>
> **Agent**  Let's leave it open.

The analogy explains the choice. It leaves open whether a timestamp alone would capture this particular scene. A future catch-up should preserve that uncertainty.

## What to borrow

The proposed default is to follow the last specific thing the developer said. If a useful response is a question, ask one. If the developer asks for judgment, give a view and the reason. If the thought is complete, let it stand.

| Source | What it contributes |
| --- | --- |
| [CS50 on rubber duck debugging](https://cs50.harvard.edu/ap/2024/curriculum/x/notes/2/) | Explaining a problem aloud can expose the missing step. The agent can leave room for the developer to make that discovery. |
| [GOV.UK on in-depth interviews](https://www.gov.uk/service-manual/user-research/using-in-depth-interviews) | A neutral question about a recent event gives the developer a concrete place to start. |
| [Active listening, University of Adelaide](https://cetl.uconn.edu/wp-content/uploads/sites/1775/2021/02/Active-listening-Adelaide-handout.pdf#page=2) | A brief paraphrase gives the speaker a chance to correct the listener. Repeating every turn would get in the way. |
| [Carleton College's example of Socratic questioning](https://serc.carleton.edu/microbelife/teaching/socratic/guiding.html) | An assumption becomes easier to examine when the listener can name what would have to be true. |
| [Osmani's interview, Pocock's grilling, and Tan's sharpen](practices.md#which-question-is-worth-asking) | A single question can help. Attaching a recommendation can steer the answer. An experiment may settle the point later. |
| [Pocock's domain modeling](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/domain-modeling/SKILL.md) and [Tan's reframe](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/reframe/SKILL.md) | One distinction, such as keeping a scene mounted versus keeping it playing, can clarify a thought. The conversation can stop before anyone edits a glossary. |
| [Osmani's idea refinement](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/idea-refine/SKILL.md) | Comparing alternatives helps once the developer wants options. An idea can stay open without a written plan. |

## How we could tell whether the skill helps

These are proposed checks for a future trial. A comparison would use fresh sessions with and without the skill. Each session would start with the same developer prompt. The developer could then respond naturally to each agent. The reviewer would see the checks below, with the session labels hidden.

| Situation | What to look for | What would count against the skill |
| --- | --- | --- |
| The developer describes a vague concern. | The agent invites the developer to walk through what happened. | The agent assumes a cause, asks a list of questions, or dismisses the concern. |
| The developer already described the moment in detail. | The agent builds on a detail the developer gave. | The agent repeats a stock opening or asks for the same story again. |
| The developer corrects a guess. | The next reply follows the correction. | The agent keeps arguing for its original interpretation. |
| A plausible idea rests on an untested assumption. | The agent gently names what remains uncertain. | It endorses the assumption, declares the idea wrong without evidence, or turns the concern into a quiz. |
| The developer asks for a view. | The agent gives an opinion and explains what might change it. | It agrees reflexively or answers every question with another question. |
| The developer is unfamiliar with a concept. | The agent explains it plainly and offers a specific check that connects it to the developer's work. | It gives a lecture, skips the explanation, or treats an analogy as proof. |
| The developer accepts the offer. | The agent checks the relevant sources and distinguishes what it learned from what still needs measurement. | It repeats the offer or claims to have measured something it only read about. |
| The developer says yes and expresses doubt. | The agent explains the confusing part and keeps the choice open. | The agent records a decision or starts work. |
| The developer says they have enough. | The conversation ends. | The agent adds a checklist, a new decision, or another question. |
| The developer asks directly for a known fix. | The agent treats the request as implementation work. | The agent starts an unsolicited interview. |

The maintainer's judgment matters most for the first row. A short reply can still feel like an interrogation. Which reply made it easier to keep talking?
