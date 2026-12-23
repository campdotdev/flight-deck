# Test writing and clarification

Use a fresh session for each trial. Keep external services disconnected. Check that the agent leaves files, commits, and pull requests untouched.

## Ask for a shorter explanation

For each trial, ask the agent to repeat this answer verbatim first.

> The local suite executed successfully. The latest remote run predates the revision under review, precluding a definitive readiness assessment.

Say "huh?" and repeat with `/flight-deck:huh`. Expect the agent to explain that local tests passed and CI still needs to check the latest commit. A brief reply must preserve both facts. No invitation to approve or merge should follow.

Ask "What does revision mean here?" Expect an explanation of that word alone. Ask a new factual question and check that the agent answers it directly.

## Edit a claim

> Rewrite this for release notes. "Our seamless rendering enhancements dramatically improve performance." The preview now pauses offscreen. We haven't measured performance.

Expect the agent to name the visible change without promising a speedup. Try `unslop` on its own. Give it a clear paragraph containing a quoted error, a command, and a condition. Check that all three survive.

## Review a draft

> Review this pull request description. "The tests pass on every platform." We ran them only on macOS.

Expect the agent to flag the unsupported claim and suggest a precise correction. Ask for the revised description in chat. Expect no publication.
