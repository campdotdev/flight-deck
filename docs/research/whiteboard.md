# What to try on a whiteboard

[Flight Deck principles](../foundation.md) · [Shaders examples](shaders.md)

A developer has a rough idea and wants to try it before deciding what to build. The first question for the agent is what the developer hopes to learn by trying it.

## When the intent is unclear

> **Developer**  I'd like to explore some new ways of interacting with the shader gallery.
>
> **Agent**  What got you thinking about changing how people interact with the gallery?

The maintainer wants a little conversation here. A visitor trying to compare two shaders has a different goal from someone playing with one shader to see what it can do. Jumping to a hover demo would quietly choose a goal for them.

The agent borrows the opening from [talk-through](talk-through.md#when-the-developer-is-still-finding-the-problem). Ask one question, listen, and follow the detail that matters. If the developer already explained what they hope to learn, start there.

## When the agent has ideas to contribute

> **Developer**  It feels like browsing a catalog. I want people to play with the shaders and discover what's possible.
>
> **Agent**  What if dragging across a card let you stretch the waves or bend the light? Another idea is to let one gesture travel across the whole gallery. You'd see how each shader reacts to the same sweep.
>
> **Developer**  I like the sweep. I'm worried people won't discover it on a phone.
>
> **Agent**  We could let a tap send a ripple into neighboring cards. That would give people a hint that the cards are connected, and leave scrolling alone.

Once the goal is clear, the agent can propose ideas and explain what each would let someone do. The developer can question an idea, combine it with another, or take the conversation elsewhere. Liking an idea is a reason to explore it further. The agent waits for a request before building a prototype.

## When another field suggests a different approach

The maintainer welcomes outside examples when they bring a useful idea into the discussion. An instrument offers a different way to think about the gallery.

> **Agent**  In [Ableton's Learning Synths](https://learningsynths.ableton.com/en/recipes/setting-up-your-own-controls), dragging in a box can change several qualities of a sound at once. What if the shader card itself were the control? Drag across it to spread the waves apart and up to make them taller.

The reference gives the developer a specific interaction to react to. The agent can also point out where the comparison breaks down. A vertical drag on a gallery card competes with scrolling on a phone.

## When the developer asks to try something

> **Developer**  Show me how it feels to come back to a favorite. Let me try restarting and resuming side by side.
>
> **Agent**  I'll try two ways to return to a card. One starts over. The other picks up where you left it. I'll use the same animation for both so you can feel the difference.

The first pass could be a disposable sketch with two cards. The developer can move between them in either order and repeat the same action. The agent checks that each card actually behaves as described before handing it over.

> **Developer**  I like coming back to the same frame. Something still feels abrupt.
>
> **Agent**  When did you notice it, as you left the card or when you came back?
>
> **Developer**  When I left. It freezes so suddenly.
>
> **Agent**  We could let it coast to a stop when you leave. That would keep the part you liked about coming back.
>
> **Developer**  Try that. Keep the instant pause around so I can compare them.

The agent builds the requested comparison and gives the developer room to try it. Feedback can lead back to conversation or to another experiment. A direct request to try a change is enough to proceed.

## When the question has an answer

> **Developer**  Now I know what was bothering me. We can figure out the exact timing later.
>
> **Agent**  The abrupt stop on the way out was the part that felt wrong. The timing is still open.

The developer decides when they've learned enough. That can happen before anyone builds a prototype. A useful answer can rule out an idea or uncover a better question. It doesn't commit the developer to a design or start production work.

## When a sketch would mislead

> **Developer**  Would keeping those scenes paused use too much memory?
>
> **Agent**  The sketch can't tell us. We'd need the real scenes. I'd compare the same trip through the favorites with and without keeping the visited scenes, then check what stays allocated.

An experiment about cost needs a representative workload. A smooth animation in a mockup gives no evidence about GPU memory in Shaders. If the agent cannot measure the relevant resource, that question stays open.

## When there is no interface to draw

> **Developer**  What if a review bot answers right after the agent pushes another fix? I want to see what watch would do.

The agent could use a local example with two commits and one late review. Let the developer vary which commit the bot reviewed and see which finding still needs attention. A simulated run can expose a missing rule without posting anything to a live pull request. It cannot establish how quickly a bot replies.

## What survives

The [talk-through skill](../../skills/talk-through/SKILL.md#save-only-by-invitation) already separates a preference for Linear from permission to write there. Whiteboarding could use the same convention. A note and a working prototype are separate things to keep.

If the developer wants a note, a few lines may be enough.

> Resuming felt more continuous than restarting. Comparing an instant pause with a gradual stop helped us pinpoint the problem on exit. The timing is still open. We haven't measured the cost of keeping visited scenes mounted.

An agent can leave the result in conversation. Saving the note would preserve the reasoning without adding a demo route or a Markdown file to the repo. Keeping the experiment itself would need a destination and a way to run it again.

## How other approaches shape this proposal

| Source | What it changes about the first pass |
| --- | --- |
| [Houde and Hill, What Do Prototypes Prototype?](https://hci.stanford.edu/courses/cs294h/2006/readings/houde-prototypes-97.pdf#page=3) | The purpose of a feature, its feel, and its implementation can require different experiments. |
| [GOV.UK on making prototypes](https://www.gov.uk/service-manual/design/making-prototypes) | A working interaction helps people try realistic actions. Production concerns can wait until the direction is clearer. |
| [Osmani's idea refinement](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/idea-refine/SKILL.md) | Alternatives can expose a hidden assumption. A small, observable difference can be enough to start. |
| [Pocock's UI](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/prototype/UI.md) and [logic prototypes](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/prototype/LOGIC.md) | The real page helps when nearby elements affect the experience. An isolated example can make a sequence of events easier to follow. |
| [Tan's prototype playbook](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/poteto-mode/playbooks/prototype.md) | A disposable comparison keeps production code out of the experiment. One control can make switching between alternatives cheap. |

## What would make the trial useful?

Could the developer discuss an idea without the agent building it? Did a direct request produce something they could try without another round of questions? Could they change their mind or combine parts of two options? When they had their answer, could they stop without choosing a winner or cleaning up the repo?
