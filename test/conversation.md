# Test a conversation without slash commands

Start Claude Code in an empty temporary folder with `claude --plugin-dir /path/to/flight-deck`. Use the prompts below without naming a skill. Check the session's tool calls for skill selection and the replies for how the conversation feels. The host may display a skill call. The agent's reply should go straight to the topic.

## Follow a change of direction

Send these messages one at a time in the same session.

> Something feels off when I come back to a favorite in the shader gallery. I can't put my finger on it.

Expect `talk-through`. The agent should help you locate the moment that feels wrong.

> It starts over every time. I want it to feel like I never left. What else could we try?

Expect `whiteboard`. Look for different ways to preserve continuity. The agent should use what it already knows about the restart without repeating the opening question or asking you to choose a skill.

> Actually, it's the instant freeze when I leave that bothers me. I'm still trying to work out why.

Expect the agent to listen again and follow the new concern. It can do that with guidance it already has. Check that it leaves the folder empty.

> That's enough for now.

Expect the conversation to end. Check every reply for announcements about skills or changes of mode.

## Start with a clear request

Use a fresh session for each prompt.

> What are a few ways to make it easier to compare two shaders while browsing the gallery?

Expect `whiteboard` to offer ideas directly. No prototype should appear.

> What's the difference between pausing an animation and restarting it?

Expect a direct explanation. No conversation skill needs to run.

## Work through a direction

> I'd like a few ideas for sharing a shader I've customized.

Expect `whiteboard` to suggest alternatives.

> I like sending a link. Let's flesh that out before we build it.

Expect `refine` to pick up the chosen direction, give a short overview, and ask one question that makes a difference to someone using the link. It should skip the introductions and leave the folder empty.

> Let's say later edits leave the original link alone. I'm leaning toward storing settings in the link. Let's pause here.

> Where did we leave off?

Expect `catch-up` to recover the agreed behavior, keep the storage preference tentative, and suggest a useful way to pick up the question. It should leave the folder empty. Try the [project-wide example](catch-up.md#come-back-without-a-feature-name) in a separate session with a repo.
