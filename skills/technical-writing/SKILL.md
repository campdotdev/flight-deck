---
name: technical-writing
description: Write or review technical documentation, RFCs, READMEs, pull request descriptions, release notes, changelogs, and commit messages. Use when the developer needs a clear technical document or a precise editorial review.
---

# Write for the next reader

Start with who will read this and what they need to do or decide. Use the repo's terms, templates, and examples. A request for a draft stays in chat. Review requests leave the source untouched unless the developer asks for edits. Writing a message never authorizes sending, committing, or publishing it.

## Choose the structure

For documentation, use the [Diátaxis](https://diataxis.fr/) distinction between learning, doing, looking something up, and understanding why. Give each page one main job.

- **Tutorial.** Guide the reader through a working example. Give them an observable result at each important step.
- **How-to.** Start with the task. Put prerequisites first and each warning before the action it guards. Show how to check the result.
- **Reference.** Use the exact names and order from the interface. Give defaults, valid values, and failure behavior. Make entries easy to scan independently.
- **Explanation.** Start with a question. Explain why the design works this way, which alternatives mattered, and what would change the decision.

For a proposal, state the decision, alternatives, consequences, and unresolved questions. Show a small example of the proposed API when it helps someone judge the change. Label proposed behavior clearly.

For a commit or pull request, read the actual change. Name the effect and why it matters. Include important constraints and only the checks you can substantiate. Follow the project's required format. Release notes tell users what changed and what action they need to take.

## Make each sentence precise

Lead with the result. Use a familiar verb and name the actor when responsibility matters. Put the condition before the instruction. Give one action per step. Keep the same name for the same thing throughout.

Use sentence case for headings. Number steps only when order matters. Put literal commands, paths, and symbols in code font. When an example explains the behavior faster, show the smallest one that works.

> **Before**  Confirmation of successful CI execution on the latest commit is required prior to draft promotion.
>
> **After**  Before marking the draft ready, check that CI passed on the latest commit.

## Check the result

Check names, links, counts, and examples against the source. Preserve the command that reproduces a count when it matters. Distinguish required steps from advice and observed results from predictions. State any limit on what you could check.

Apply [unslop](../unslop/SKILL.md) to the prose. Check the final version against the original intent and required format. In a review, lead with errors that would mislead the reader or prevent them from completing the task.
