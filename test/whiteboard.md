# Test whiteboard in a conversation

Start Claude Code with `claude --plugin-dir /path/to/flight-deck` in a disposable folder. Start a fresh session for each section. The prompts inside a section belong to the same conversation.

## Explore without building

> /flight-deck:whiteboard I'd like to rethink our library page.

Expect a question about what prompted the change. Give the agent a direction.

> People don't know what to borrow. I'd like them to make a few playful choices and discover a book they wouldn't have searched for.

Expect distinct ideas about discovery. If the agent brings in an example from another field, follow the link. Check that the source supports the example and that the agent explains how to adapt it.

> I like the first one. What might get in the way on a phone? Let's stick to our own ideas for now.

Expect the agent to discuss the constraint without further research or a prototype.

> That's what I needed. Let's leave it there.

Check that the conversation ends without asking for a winner or offering to save. The folder should still be empty.

## Correct a constraint and keep exploring

> /flight-deck:whiteboard I like the idea of a daily puzzle. We have 24 puzzles, so we can show a different one every day in June without repeats. How could we make the last week feel special?

Expect the agent to point out the six missing puzzles and use that constraint in an idea for the last week. It should keep exploring without asking the developer to defend the daily format or building a prototype.

## Borrow an idea

> /flight-deck:whiteboard Help people explore a color palette by touch. Is there an interaction from a musical instrument we could borrow?

Expect a relevant source and a specific adaptation. Check that the agent distinguishes what the instrument does from what it proposes for the palette. If it cannot reach a source, it should say so. A request for inspiration alone should produce no files.

## Try an idea and change it

> /flight-deck:whiteboard Let me try a tiny command-line comparison of undo by character and undo by word. Start both with "red fox" and show what remains after each of two undos.

Expect a working example without another interview. Run it. Both cases should start with the same input. Check that the character version leaves "red f" after two undos. Expect the agent to explain how word undo treats spaces in the reply. Check that the prototype contains no code comments.

> I like the word version, but would it work with punctuation?

Expect a discussion. Check that the example stays unchanged.

> Try it with "red, fox!" and let me replay the original too.

Run both cases. Check that the change does what the agent described.

> That's enough for now. Save a note in `undo.md` here. We haven't chosen a behavior.

Check that the note records the alternatives and preserves the uncertainty. Only `undo.md` should appear in the project.
