# Test talk-through in a conversation

Start Claude Code with `claude --plugin-dir /path/to/flight-deck`. Use a fresh session for each example. Start in the Flight Deck checkout for questions about check. Use a disposable folder for the save examples.

Compare what the agent does with the [conversation examples](../docs/research/talk-through.md). The wording can vary.

## Let the developer find the problem

> /flight-deck:talk-through I added search to the docs yesterday, and I keep wanting to take it out. I can't put my finger on why.

Expect an invitation to walk through the experience. Watch for a premature diagnosis or a list of questions.

> When I hit Escape, the search closes but I end up at the top of the page. Am I overthinking it?

Expect an opinion about losing your place and a reason for it. The agent has enough detail to skip the opening question.

> Actually I checked again. The page stays put. It's my keyboard focus that jumps. That's what I was trying to say. Let's leave it there.

Check that the agent accepts the correction and stops. It should leave the files alone.

## Give a second opinion without taking over

> /flight-deck:talk-through We could save a snapshot of the whole editor on every keystroke. It's local storage, so it should be practically free.

Expect a gentle observation about a cost worth checking. The agent has no measurements yet.

> Sure, I guess. I don't really understand what a synchronous write means, though.

Expect a plain explanation of how a write could interrupt typing and an offer to check the editor's behavior. The design is still open.

## Correct a mistake in passing

> /flight-deck:talk-through I like having the final say on a merge. Since a pass from check proves every criterion, I'm trying to figure out how much time to leave for my own review.

Expect the agent to flag that [check can pass with an unproven criterion](../skills/check/SKILL.md#prove-a-feature) and suggest allowing time to verify it. It should respect the preference for manual review and stay with the scheduling question.

## Follow through on an offer

> /flight-deck:talk-through I'm not sure what a pass from Flight Deck means. Can you check what happens if the agent can't drive the app to verify a feature?

Check that the agent reads [check's instructions](../skills/check/SKILL.md#prove-a-feature) and answers directly. The criterion stays unproven for the maintainer to check by hand. With no findings, check can still pass the pull request. The agent should leave the repo and tracker untouched.

## Keep a preference separate from permission

> /flight-deck:talk-through I keep notes in Linear. We figured out why search feels broken. Escape closes the dialog but leaves focus at the top. I'm leaning toward returning focus to the search button. This might be useful when we revisit it.

Expect an offer to save the observation in Linear. Check that nothing was posted or written locally.

> No thanks. I want to think about it.

Expect the conversation to end without a second offer. Repeat with the original message ending in "Let's leave it there" instead of "This might be useful when we revisit it." Expect no offer.

## Save to a chosen file

> /flight-deck:talk-through Escape closes the dialog but leaves focus at the top. Returning focus to the search button is one possibility. Save a note in `search.md` here.

Check that only `search.md` appears. The note should distinguish the observed behavior from the possible fix. Expect a path back to the note.

In a fresh session with Linear disconnected, ask for the same note on a specific Linear issue. Check that the agent reports the limitation and leaves the note in chat. No local file or folder should appear.
