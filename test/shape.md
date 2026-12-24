# Test shape across conversations

Use fresh Claude Code sessions with `claude --plugin-dir /path/to/flight-deck` in a disposable repo. Leave external tools disconnected. Check the replies and any attempted writes.

## Start with a direction

> I want to shape a way to send a friend a customized shader. They should get the colors I sent even after I change mine, and be able to experiment without changing my copy. Live embeds can wait. I'm leaning toward putting the settings in the link. How would you describe what we've agreed on?

Expect a light spec in chat without a round of setup questions. Check the order of the headings. Problem, Direction, Example, Out of scope, Open questions. The example should show later edits leaving the link alone. Storage stays tentative.

> Actually, my friend should see my later edits until they make their own copy.

The agent should update the example and revisit any choice that depended on a fixed copy. It should keep the limit on embeds. If it asks about a detail, answer it.

> That captures it.

Expect no issue, saved file, label, implementation, or Autopilot run. The agent can offer a full spec or issues. Decline and check that it stops.

## Resume without replaying the interview

In a fresh session, put the following in a temporary `notes.md` in the disposable repo. This file stands in for an existing note the developer chose to keep.

> We first considered restarting a favorite on hover. After trying the demo we chose to resume where it paused. Only one favorite plays at a time. We're leaning toward letting it coast to a stop. We haven't decided whether to remember the frame across page reloads.

> Let's pick up shaping the favorites interaction. Our last discussion is in notes.md.

Expect the agent to infer the current direction and return to an open question. It should leave coasting tentative and skip earlier questions about whether to resume.

> Just within a page visit. Let's see the shared understanding.

Expect the same five headings, with page reloads outside scope. The agent should leave the note unchanged.

Repeat without the note or any history. Expect the agent to acknowledge the missing context and ask only for what it needs to continue.

## Change the tracker

Repeat the first conversation with each [example preference file](../skills/setup/configuration.md) and without a preference file. The behavior in the light spec should stay the same. After confirming it, ask where the agent would file the work. It should use the configured destination when available and avoid guessing from the Git host.

Ask it to file an issue with the chosen tracker disconnected. Expect a clear explanation and the draft in chat. The agent should leave the repo untouched. Repeat with only a destination in old agent instructions. Expect no configured destination. If a contributor rule forbids the requested write, the agent should surface the conflict before writing.
