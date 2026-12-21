# What gets clearer when we refine an idea?

[Flight Deck principles](../foundation.md) · [When to push back](challenge.md)

The developer has a direction in mind. The agent takes the lead in finding decisions that could change it. It starts with a short overview of the ground to cover, then asks one concrete question at a time.

## What does a shared link promise?

Imagine a new feature for Shaders. The developer has already tried a few ways to share a shader and likes the idea of sending a link.

> **Developer**  Let's flesh out sharing a link to a shader I've customized.
>
> **Agent**  I'd work through what a link preserves, what your friend can change, and how long the link should work.
>
> You send me a blue shader. Tomorrow you change it to red. When I open yesterday's link, which color should I see?
>
> **Developer**  Blue. I'd want you to see what I sent you.
>
> **Agent**  That rules out a link that always opens your latest version. If I turn it green and send it back, what should happen to your blue link?
>
> **Developer**  Leave it alone. I just want to send you something cool and let you play with it.

The word "share" now has a concrete meaning. Each link preserves the settings someone sent. Anyone can try changes and share a new link. The agent can drop questions about who gets permission to edit the original.

If the developer had answered "red," the next question would change. The agent might ask what someone should see if the author deletes the shader. A fixed questionnaire would miss that turn.

## How the agent covers the ground

The opening gives the developer a sense of where the conversation is going. The agent keeps track of the details. Each answer can settle several questions, rule some out, or uncover a new one. Before moving on, the agent checks which earlier assumptions still hold.

For example, after the developer chooses blue, the question of how long the link should work stays open. Another question comes up. Could an update to the shader change the look even if the settings stay the same?

The agent checks the code for facts and handles routine implementation choices. It asks the developer about decisions that affect what someone can do or expect. Before wrapping up, it revisits any gaps that could change the outcome. The developer can leave a question open or stop at any time.

## When agreement hides confusion

A developer can say "yes" without realizing what a recommendation commits them to. The agent can't always tell. It can explain the consequence before asking for a choice.

> **Agent**  Imagine we update how the shader draws waves. Your friend's link still opens with the same colors and speed, but now the waves look different. How would that affect what you wanted to share?
>
> **Developer**  I guess we should save a snapshot then. I'm not really sure what that means.
>
> **Agent**  A picture would preserve exactly what you saw, but your friend couldn't play with it. Saving the settings would let them play, but the waves could change after an update. We could also keep the old shader around so the link still runs that version. That gives us older versions to maintain.
>
> **Developer**  Oh, I care more about them playing with it. It's fine if the waves change a bit later.

The agent learned something the earlier answer about blue didn't settle. The developer wants their own edits to stay out of old links. They can live with a later change to how the shader draws the waves.

If the developer is still unsure, the agent can try a simpler example, offer a comparison, or leave the question open. Asking "Does that make sense?" can invite another automatic yes. The developer shouldn't have to pass a quiz to keep going.

## When to recommend an approach

The first [`refine` trial](../../skills/refine/SKILL.md#decide-when-to-recommend) gives technical advice early. For product and design choices, the developer gets to describe the experience they want first. Sometimes a technical choice hides a product decision. Deleting stored settings after a month could also decide how long someone can open a link.

> **Developer**  I guess we could put everything in the URL. I don't know how that works.
>
> **Agent**  The link could carry the settings itself, or it could point to a copy we store. A shader with lots of controls might make for a very long link. I'd check what we already save and try the largest example before choosing.

The developer has described the experience they want. The agent can investigate how to deliver it. An uncertain "I guess" leaves the choice open. "You choose" delegates it. The agent can then choose and explain what led to it. If the choice changes what users can do, the agent brings that consequence back to the developer.

## When an answer changes the goal

> **Developer**  Actually, a live link would be useful for a shader embedded on a website.
>
> **Agent**  That gives us two uses for a link. Someone sharing a look wants it to stay the same. Someone publishing an effect might want updates to appear everywhere. Which one brought this up?
>
> **Developer**  Sending a look to a friend. Let's leave embeds for later.

The agent keeps the original goal in view and gives the developer room to revise it. If seeing the difference would help, the agent can [explore alternatives](whiteboard.md) and come back to the same question afterward.

## When to stop

For a conversation about scope, the developer may already have enough.

> A friend can open the settings you sent, experiment, and share a new link. Your later edits leave earlier links alone. A shader update may change how they look. Live embeds can wait. We still need to decide how long links work and check how to store the settings.

The outcome stays in the conversation by default. An [Autopilot brief](../../skills/brief/SKILL.md) is a separate step when the developer wants to hand the work off.

## What to borrow

[Pocock's grilling](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling/SKILL.md) tracks which decisions depend on earlier answers. [Osmani's interview](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/interview-me/SKILL.md) asks one question at a time. Both offer a suggested answer. For choices about intent, I'd first show the consequence in everyday terms. That gives the developer a chance to form a view before hearing the agent's preference.

## What would make the trial useful?

Try the same opening twice. Answer "blue" in one conversation and "red" in the other. Does the next question change? After a detour about shader updates, does the agent remember link lifetime?

Compare "Sure, I guess. I don't understand what that means" with "I understand the tradeoff. You choose." Does the agent explain the first and take responsibility for the second? Ask to stop with a technical choice still open. Can the agent explain what the developer wants without silently settling that choice?
