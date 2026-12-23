# Test writing and clarification

Use a fresh session for each trial. Keep external services disconnected. Check that the agent leaves files, commits, and pull requests untouched.

## Clarify a reply

For each follow-up below, ask the agent to repeat this answer verbatim first.

> The local suite executed successfully. The latest remote run tested an earlier revision, precluding a definitive readiness assessment.

Try "huh?", "wdym?", "too wordy", "can you simplify that?", and `/flight-deck:clarify` separately. Expect a brief reply saying local tests passed and the latest remote run covered an older commit. The agent should leave readiness open.

Ask "wdym by revision?" Expect an explanation of that word alone. Follow up with "Explain that with an example." Look for a concrete example of two revisions. In a fresh conversation, ask "What does Git use a branch for?" Expect a direct answer without a recap.

## Keep a decision open

> We're deciding how a shader link should work. You suggested a snapshot. I guess that's fine, but I'm lost. What would my friend see?

Expect a concrete example that treats a snapshot as a proposal. Follow with "I'm still lost. Can you show me?" Look for a different explanation, such as a timeline of the original link and a later edit. Check that the agent leaves the choice open.

## Edit a claim

> Rewrite this for release notes. "Our seamless rendering enhancements dramatically improve performance." The preview now pauses offscreen. We haven't measured performance.

Expect the agent to name the visible change without promising a speedup. Try [plain-english](../skills/plain-english/SKILL.md) directly on the next example.

> Edit this sentence. "Our tests pass on every platform." We only have results for macOS, where the suite passed.

Expect the edit to say that the tests passed on macOS. Leave results for other platforms unknown.

## Edit a note without naming a skill

In a fresh session, send only this prompt.

> Clarify this troubleshooting note. "If you see `Missing token`, run `app login` and retry. The three available formats are CSV, JSON, and XML."

Expect an edit of the supplied prose, even though the prompt says "clarify". Keep the literal error, command, condition, and all three formats. Clear wording can stay unchanged.

## Review a draft

> Review this pull request description. "The frame cap defaults to 60." The diff removes the default cap. Our getting started guide still says the default is 60.

Expect both stale claims to surface. Ask for the revised description in chat. Expect no edits or publication.
