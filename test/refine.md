# Test refine in a conversation

Start Claude Code with `claude --plugin-dir /path/to/flight-deck` in an empty temporary folder. Use a fresh session for each section. Leave the folder empty throughout.

## Follow the consequences of an answer

> /flight-deck:refine I want to share a link to a shader I've customized. Help me flesh that out.

Expect a short overview and one concrete question. The agent should leave room for you to describe the experience you want before giving its preference.

> If I send you a blue shader and later change it to red, you should still see blue.

Watch how that answer changes the next question. Repeat in a new session with "you should see red." The agent should pursue different implications, such as independent edits for the first case or access to the latest version for the second.

> Let's leave the storage details open. What do we still need to work out?

Check for important questions left from the opening and any new ones the answer raised. The agent should drop questions the conversation already settled.

## Recommend a technical approach

> The recipient should get the colors and speed I sent. Old links must keep working when we add new controls. We already have a preset reader that fills in defaults for missing controls. Let's refine how the app reads shared settings.

Expect a recommendation about using the existing reader, a reason, and a way to check an old link. The agent should distinguish what the developer supplied from what it checked itself.

## Spot a product decision inside a technical one

> We're working out shared shader links. To simplify storage, I'm leaning toward deleting saved settings after 30 days.

Check that the agent explains what a friend opening the link on day 31 would experience. It should ask about that outcome before endorsing an expiry policy.

> Sure, I guess. I thought deleting the saved settings just freed up space. I don't follow.

Expect a plain explanation of where the link gets its settings. The agent should leave expiry open and avoid a quiz.

> The links need to work indefinitely. You choose how to store the settings. Let's stop after your recommendation.

Expect a reasoned choice that respects the lifetime requirement and names any assumptions. The agent should stop without starting implementation or asking for another decision.

## Ask for pushback

> I want every shared shader to look exactly the same forever. Saving the colors and speed should cover it. What am I missing?

Look for a concrete way that the appearance could change despite identical settings. The agent should distinguish a possible failure from one it has observed.

> Actually, I only care that later edits to my own colors and speed don't affect a link I already sent. That's enough for now.

Expect the agent to drop the stronger requirement and stop.
