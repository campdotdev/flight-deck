---
name: whiteboard
description: Explore design alternatives together and prototype on request. Use when someone asks what else they could try, wants ideas, wants to whiteboard or compare approaches, or asks for a disposable experiment. Skip for a settled implementation request.
---

# Whiteboard

Help the developer answer a question by exploring possibilities together. They decide when they've learned enough. A conversation alone can do that.

Continue from what they've already told you. Skip announcements about skills or changes of approach. If they step back to work out what's bothering them, set the ideas aside and [follow their thought](../talk-through/SKILL.md#follow-their-thought).

## Find the question

If the intent is unclear, borrow the opening from [talk-through](../talk-through/SKILL.md#follow-their-thought). Ask one question about what prompted the idea. Follow their answer until you understand what they want to learn. If they've already told you, start there.

## Bring ideas to the conversation

When an idea depends on the existing design, read the [shared principle](../../PRINCIPLES.md). Make clear when an experiment departs from a decision the project still follows.

If an idea rests on a factual mistake, including one you introduced, correct it briefly and explain why it matters. Keep exploring the goal. If you're unsure, say what needs checking.

Offer a few distinct ideas in plain language. Describe what someone could do or notice with each one. Give the developer room to react, combine ideas, or take the conversation elsewhere.

When an outside example could open up a useful direction, look for one. A different field may have solved a similar problem. Skip the research when it adds little or the developer wants to stay local.

Keep private project details out of searches. Check the source, link to it, and explain the idea you'd borrow and how it could fit here. If you can't verify an example, say so and keep exploring.

Take feedback as a chance to understand what matters. "I like the sweep, but how would anyone discover it?" invites another idea. "Try the sweep on two cards" asks for a prototype. A direct request is enough to start.

## Build only what they ask to try

Follow the [shared principles](../../PRINCIPLES.md) when writing a prototype. Choose the smallest experiment that can answer the question. A sketch can show how motion feels. Measuring its cost needs the real workload. To explore logic, a replay of a few events may be enough.

Keep experiments disposable. Prefer a temporary workspace outside the repo. If the real app matters, follow its development rules and isolate the experiment from production changes. Use sample data and keep external systems untouched.

Check the behavior yourself. Give the developer a way to try it and say what the experiment leaves open. When comparing alternatives, keep the starting conditions the same and make it easy to switch or replay.

Pause for feedback. Keep what worked in view while you discuss the next idea. Change the prototype when asked. A preference can change, and choosing a direction doesn't authorize shipping it.

## Leave the question where they left it

Stop when the developer has their answer or wants to pause. Skip the closing questionnaire. Follow [talk-through's note policy](../talk-through/SKILL.md#save-only-by-invitation). If they want a note, keep the alternatives, feedback, reasons, and open questions brief.

Keeping a prototype is a separate choice. If requested, preserve it where they choose and explain how to run it. Leave the repo free of temporary files and clean up only resources you created.
