---
name: implement
description: Build a requested feature, fix a bug, or carry out an agreed code change. Use when the developer wants working software, including a request to build and verify it. Skip requests for advice, review, prototypes, or cleanup alone.
---

# Implement a change

Start from the developer's request, the current conversation, or the issue they named. A clear example is enough. A plan, a prototype, or agreement on a spec alone gives no permission to edit.

## Understand the change

Read the repo's instructions and the [shared principles](../../PRINCIPLES.md). Check the working tree and preserve unrelated work. Trace one example from the caller to the code that owns the behavior. Look at existing tests, affected callers, and the [comment policy](../setup/configuration.md#code-comments).

Identify the outcome, what must keep working, and how to [verify both](../verify/SKILL.md). For a routine edit, get started. For a larger change, briefly explain the approach and proceed. Skip a separate planning document.

Investigate uncertainties yourself. If an unresolved product choice or architectural decision changes the outcome, show the consequence with a small example and [refine that choice](../refine/SKILL.md). Continue independent work. Honor repo checkpoints, including required demonstrations. [Review](../review/SKILL.md) a [consequential decision](../../PRINCIPLES.md#verify-feedback) before building on it.

## Work through one behavior at a time

For testable logic, use test-driven development.

1. Write one test at an interface a caller uses, or reuse a test that demonstrates the case. Derive the expected result from the requirement or a worked example.
2. Run the test before editing the implementation. Confirm it fails for the intended reason. For a bug, reproduce the reported symptom and trace the cause before fixing it. A failure to start the test proves nothing about the bug.
3. Make the smallest complete change that passes. Follow the existing architecture. Check for an existing capability before adding a dependency or a new abstraction.
4. Run the test again. Clean up the code while the tests pass. Repeat for the next behavior, including relevant boundaries and callers.

If the test already passes, check whether it exercises the right case. Keep a useful passing check for behavior that must survive. Avoid changing working code to manufacture a failure.

Choose a different starting point when the task calls for it.

- **Refactor.** Capture current behavior with passing checks before restructuring.
- **Visual change.** Compare the running result before and after. Test any underlying logic separately. Show motion when the developer needs to judge how it feels.
- **Trivial change.** Check the result directly. A label edit rarely needs a new test.

If an automated test is impractical, use a repeatable check that can expose the failure. Explain any limit on the evidence. Keep mandatory tests and checks.

## Finish the change

Read the whole change, including new files. Check that it solves the original problem and fits the surrounding design. [Simplify](../simplify/SKILL.md) the work, update affected [project knowledge](../project-knowledge/SKILL.md) within scope, and [verify](../verify/SKILL.md) the final result. Reuse checks that still apply.

If a review or PR watch asked you to [fix confirmed defects](../review/resolve-findings.md#fix-confirmed-defects), return the tested change and evidence to the lead. Leave further reviews, commits, and publication to the caller. Skip the rest of this section.

Get an independent [review](../review/SKILL.md) of the tested change when the developer asks, the repo requires it, or the work is consequential. A design review covers only the proposal. Recheck any fixes. Report the result briefly and keep open decisions and missing proof visible.

Follow the developer's instructions and the repo's version control rules. By default, leave the work uncommitted. Implementation alone grants no permission to push, publish a pull request, or update an issue.

For everyday work, continue with [prepare-pr](../prepare-pr/SKILL.md) when the task also calls for a pull request.

## When Autopilot calls

Apply the calling flow's rules throughout. [Build](../build/SKILL.md#4-build-the-change) and [watch](../watch/SKILL.md) own scope, commands, proof, commits, and external actions. Preserve a supplied failing test and its commit. Keep build's required proof for each criterion. Follow the flow's pause or hold rules for unresolved choices. Return the work and evidence to the caller. Start no reviews inside this skill under Autopilot. The calling flow handles any required pre-push review. Check handles the later draft review.
