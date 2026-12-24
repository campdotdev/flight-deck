---
name: technical-writing
description: Write or review technical documentation, RFCs, READMEs, pull request descriptions, release notes, changelogs, and commit messages. Use when the developer needs a clear technical document or a precise editorial review.
---

# Write for the next reader

Start with who will read this and what they need to do or decide. A library user needs a working call. A contributor needs to know where to make the change and how to test it. A maintainer deciding whether to accept it needs the tradeoff.

Use the repo's terms, templates, and examples. A request for a draft stays in chat. Review requests leave the source untouched unless the developer asks for edits. Writing a message never authorizes sending, committing, or publishing it.

## Choose the structure

For documentation, use the [Diátaxis](https://diataxis.fr/) distinction between learning, doing, looking something up, and understanding why. Give each page one main job.

- **Tutorial.** Guide the reader through a working example. Give them an observable result at each important step.
- **How-to.** Start with the task. Put prerequisites first and each warning before the action it guards. Show how to check the result.
- **Reference.** Use the exact names and order from the interface. Give defaults, valid values, and failure behavior. Make entries easy to scan independently.
- **Explanation.** Start with a question. Explain why the design works this way, which alternatives mattered, and what would change the decision.

For a light spec, follow [shape's five headings](../shape/SKILL.md#shared-understanding). For a proposal, state the decision under consideration, alternatives, consequences, and unresolved questions. For an architecture decision record, explain the constraint that drove the choice, its consequences, and what might prompt a fresh look.

For a commit or pull request, read the actual change. Name the effect and why it matters. Include important constraints and only the checks you can substantiate. Follow the project's required format. Release notes tell users what changed and what action they need to take.

## Show what the reader needs to see

When the syntax answers the question, open with the smallest working example. Compare a real call with the proposed one when an API changes. Label proposed behavior clearly.

Use a diagram to show relationships, a screenshot to locate a control, or a short demonstration to show motion. Check the visual against the current behavior. Give the reader a sentence describing what to notice.

## Make each sentence precise

Lead with the result. Use a familiar verb and name the actor when responsibility matters. Put the condition before the instruction. Give one action per step. Keep the same name for the same thing throughout.

Use sentence case for headings. Number steps only when order matters. Put literal commands, paths, and symbols in code font.

> **Before**  Confirmation of successful CI execution on the latest commit is required prior to draft promotion.
>
> **After**  Before marking the draft ready, check that CI passed on the latest commit.

## Check the result

Check names, links, counts, and examples against the source. Preserve the command that reproduces a count when it matters. Distinguish required steps from advice and observed results from predictions. State any limit on what you could check.

When behavior changes, search the documentation and examples for the old name, default, or result. Update affected passages within the task's scope. In a review, point out stale guidance and give the corrected behavior.

Apply [plain-english](../plain-english/SKILL.md) to the prose. Check the final version against the original intent and required format. In a review, lead with errors that would mislead the reader or prevent them from completing the task.
