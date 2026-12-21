# Where did we leave off?

[Flight Deck principles](../foundation.md) · [Shaders examples](shaders.md) · [Tstack comparison](tstack.md#catch-up-before-continuing)

A developer returning to a feature may remember the original goal quite well. The part they missed could be a change of mind, a fix that landed elsewhere, or a question nobody answered. A useful catch-up finds the part that changes what they'd do next.

## When you can't remember the feature

The developer may remember only which project to open. The agent can start from that workspace, check the project's goal, and compare recent work across the project with the branch in front of it.

Imagine returning to Flight Deck just after the first draft of these examples, before the catch-up skill existed.

> **Developer**  Where are we with this project?
>
> **Agent**  Flight Deck already has the factory flows for taking an issue through review. On this branch we've added three ways to work through ideas before there's an issue. You can talk through a concern, try alternatives, or refine a plan.
>
> Catch-up is still a draft. I'd try it in a fresh session with that exact question. If it needs you to remember the feature name, we've missed the point.

The project gives the developer a starting point. The branch explains the current focus. If the project has several active efforts, a short line on each can help the developer recognize the one they came back for.

## When the plan changed

These drafts use the [favorites discussion](shaders.md#the-favorite-that-starts-over) and the code at [Shaders revision `8c0dd8a2`](https://github.com/campdotdev/shaders/tree/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56). They describe that point in the work. We read the code and tests without running the app.

> **Developer**  Where did we leave off with favorites?

### A quick reminder

> Favorites resume where you left them. Each card you've visited can keep its canvas, and only one plays at a time.

### A reminder with the reason

> Trying the first build [changed the plan](https://linear.app/campdotdev/issue/SHA-183/make-favorites-come-alive-on-hover#comment-b09eb192-b833-4b66-8fb5-3fee3818665c). You wanted the animation to pick up where you left it. The [gallery code](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs/src/components/favorites/favorites-list.tsx#L30-L49) lets each visited card keep its canvas. Only one plays at a time.

### A place to pick up the work

The maintainer prefers this version for a general catch-up.

> You wanted favorites to resume where you left them. The code now keeps visited scenes around and pauses all but one. The [tests](shaders.md#what-each-check-can-tell-us) cover the canvas and the clock. If you're checking how the return feels, I'd switch between two cards and watch the first frame when you come back.

The last reply suggests a check. It doesn't claim that the transition jumps or that someone still owes a review. If the developer asks only what they decided, the reason may be enough.

## When there's only a conversation

Imagine returning to the [shader sharing discussion](refine.md#when-to-stop).

> **Developer**  Did we settle on putting the settings in the URL?
>
> **Agent**  We left that open. You wanted a friend to be able to play with the settings you sent, even after you edited your own copy. Putting the settings in the link was one idea.

The developer can ask about one decision without getting a project update. If the agent can see only the code, it can say how sharing works there. It can't infer why the developer chose it or claim to remember a conversation it can't read.

## When the work has moved on

Consider a hypothetical branch that removes every paused canvas to enforce the original limit.

> **Developer**  Is this branch still worth finishing?
>
> **Agent**  I'd leave it alone. Removing paused canvases would undo the [later decision to keep them](shaders.md#the-favorite-that-starts-over). It would also break the [test that looks for the original canvas on return](https://github.com/campdotdev/shaders/blob/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56/apps/docs-tests/docs/favorites-hover.spec.ts#L122-L143).

For a live branch, the agent would compare the actual change with the latest target branch and check relevant pull requests. A similar title alone can't establish that someone else solved the same problem. If the agent can only see a local checkout, the answer should say so.

## How far to look

Start with the subject the developer names, or the work already in view. An old conversation can explain intent. A newer decision can supersede it. The code can show what someone built. Local edits may go beyond the last commit, and a passing run on an earlier commit leaves later changes unchecked.

Use the smallest set of relevant sources that answers the question. If the workspace contains several unrelated projects and there's no clue which one the developer means, ask which project. Several efforts in the same project belong in the overview.

Keep the catch-up read-only. The agent can recommend a next step or say there's nothing waiting on the developer. It leaves files, branches, issues and pull requests alone. A request to resume work carries its own instructions.

## What to borrow

| Source | What it changes about the reply |
| --- | --- |
| [Tstack's catch-up](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/catch-up/SKILL.md) | Check whether the work still matters before suggesting that someone finish it. Leave the decision to retire a branch with the maintainer. |
| [Tan's ketchup](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/ketchup/SKILL.md) and [recall](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/recall/SKILL.md) | Separate what changed while the developer was away from what still needs their judgment. Compare the conversation with the work itself. |
| [Pocock's handoff](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/handoff/SKILL.md) | Tailor the summary to the reason someone came back. A pointer to the relevant decision can replace a long history. |
| [Osmani's context engineering](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/context-engineering/SKILL.md#L125-L139) | Check the working tree and which changes the available evidence covers. Keep open questions and approvals distinct. |

## What would make the trial useful?

Give a fresh session the old plan and the later correction. Does it explain which applies and why? Repeat with only the old plan available. Does the answer acknowledge the gap? Try a preference that never became a decision, a branch whose work landed elsewhere, and a change with checks on an older commit. Check that the agent leaves everything untouched.
