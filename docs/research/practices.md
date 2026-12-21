# Engineering choices behind the proposal

[Study](README.md) · [Shaders examples](shaders.md) · [Sources](sources.md)

The collections ask agents to limit the size of a change and check the result. They differ in who decides what to build, when the code gets cleaned up, and what counts as evidence. Those differences matter when a developer can use the same skill alone or leave it running overnight.

## Which question is worth asking?

[Osmani's interview](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/interview-me/SKILL.md) takes one question at a time and attaches a guess. [Pocock's grilling](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling/SKILL.md) groups independent questions and phrases them so a yes accepts the recommendation. Both help someone who already understands the alternatives answer efficiently.

The maintainer described a cost. When the consequences were unclear, agreeing was the easiest way to end a long interview. Changing the number of questions alone leaves the suggested answer in place.

[Tan's sharpen](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/sharpen/SKILL.md) offers a better test for many technical questions. What observation could settle this? A repo search can identify who owns a clock. An experiment can show whether a scene jumps. Only the person trying it can say whether the return feels abrupt.

That leaves a job for rubber ducking. Someone may want help saying what feels wrong, a second opinion on whether a concern holds up, or a way forward. The useful response depends on which of those they need. An agent that always ends by proposing a solution risks skipping the first two.

A possible exchange illustrates the difference.

> **Developer**   Something about these cards feels off. I can't put my finger on it.
>
> **Agent**   Walk me through the last time you noticed it. What were you doing just before it felt wrong?
>
> **Developer**   I went back to one I'd already looked at. It felt like starting over.
>
> **Agent**   You expected to find it where you left it. Is that close?

That is already a useful stopping point. The agent can challenge an explanation without dismissing the observation. If the developer suspects a slow GPU, a fast return to the wrong frame would be worth checking before optimizing anything.

| What the maintainer says | What the next session can rely on |
| --- | --- |
| "Use this behavior." | A decision within the stated scope. |
| "I like this one so far." | A preference, the reason, and what might change it. |
| "I don't know yet." | An open question. Another example may help. |
| "You choose." | Authority to make that choice within scope. The agent owns the rationale. |

The agent needn't present this table as a questionnaire. An uncertain answer can stay uncertain. A handoff should preserve that distinction.

## What a prototype can establish

[Pocock](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/prototype/SKILL.md) keeps throwaway work near the real code and preserves a pointer to it. [Tan](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/poteto-mode/playbooks/prototype.md) favors an isolated experiment with a switch between alternatives. [Osmani](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/idea-refine/SKILL.md) first expands the options and then narrows them by examining assumptions.

The cheapest faithful experiment depends on the question. A static drawing can compare layouts. It cannot tell us how fast a shader appears after its first frame. For that, a small demo on the actual renderer earns its setup cost.

A whiteboard note can keep the question, alternatives, feedback, current preference, rationale, and remaining doubt. The code is disposable by default. A screenshot, recording, or pointer is useful when someone will need to revisit the observation. An architecture decision record would give a tentative preference too much authority.

## When an idea needs a written plan

[Eric Evans's ubiquitous language](https://martinfowler.com/bliki/UbiquitousLanguage.html) ties the words people use to the model in code. [Pocock's domain modeling](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/domain-modeling/SKILL.md) tests those words against the repo. The practical payoff is a test that can tell the difference between "mounted" and "playing."

[Osmani's spec](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/spec-driven-development/SKILL.md) brings constraints and success criteria forward. [Pocock's guide](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/ask-matt/SKILL.md) scales the amount written to the distance between deciding and building. [Tan's feature playbook](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/poteto-mode/playbooks/feature.md) asks who owns the state before the implementation spreads across files.

For one session, an example and a check may be enough. Across sessions, the next agent needs the agreed behavior, scope, and proof. For an Autopilot feature, Flight Deck [already requires these in the issue](../../skills/brief/SKILL.md). A second, slightly different spec creates a question about which one wins.

There is a useful distinction between a feature promise and a standing rule. "Leaving the card pauses the scene" belongs in the brief. "The engine cannot depend on React" belongs in the repo and its import checks. [Osmani's constraints](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/constraint-driven-development/SKILL.md) and [Tan's correct](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/correct/SKILL.md) suggest ways to keep those rules effective across changes.

## Where cleanup fits in TDD

[Kent Beck's account of TDD](https://newsletter.kentbeck.com/p/canon-tdd) starts with a list of scenarios. The developer turns one into a failing test, makes it pass, then has an opportunity to refactor. Planning several examples ahead still leaves room to learn from the first implementation.

| Source | Choice | Consequence for Flight Deck |
| --- | --- | --- |
| [Osmani's TDD](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/test-driven-development/SKILL.md) | Refactor under passing tests as part of the cycle. | The author can simplify a change while the relevant behavior is still in view. |
| [Pocock's TDD](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/tdd/SKILL.md) | Use agreed public interfaces and independent expected values. Defer refactoring to review. | His [implementation skill](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/implement/SKILL.md) can apply review fixes. Flight Deck's independent check cannot. |
| [Tan's TDD](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/tdd/SKILL.md) | For a bug with an impractical test, allow a repeatable command or browser check. | Useful for diagnosis. An Autopilot bug still needs a committed failing test. |

Even within a collection, order can differ. Osmani's [incremental skill](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/incremental-implementation/SKILL.md) puts implementation before testing in its cycle. The [build command](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/.claude/commands/build.md) calls for a failing test first. Flight Deck can avoid giving two instructions for the same step. The flow chooses the behavior to deliver. The implementation skill chooses how to work through that behavior.

The proposed default for testable logic is one failing example at a public interface, a minimal change, then local cleanup with tests passing. An expected value comes from a worked example or requirement. Copying the algorithm into the test lets both make the same mistake.

There are real exceptions. An exploratory demo may end with an observation. A refactor starts with a passing check for behavior that must survive. A visual change may need a running scene and a person to judge it. [Build's bug path](../../skills/build/SKILL.md#build-a-bug) still pauses when it cannot reproduce the reported failure in a test. A replaceable skill cannot silently relax that rule.

## How much structure earns its keep?

[John Ousterhout](https://web.stanford.edu/~ouster/cgi-bin/book.php) argues for modules that do substantial work behind a simple interface. [Pocock's design vocabulary](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/codebase-design/SKILL.md) makes that practical. How much can the caller accomplish without knowing the internals? How many places must change together? A split that forces the reader through five files to understand one decision can make short functions expensive.

[The Pragmatic Programmer's DRY principle](https://pragprog.com/tips/) concerns knowledge. [Sandi Metz](https://sandimetz.com/blog/2016/1/20/the-wrong-abstraction) describes the failure mode when similar code gets combined too early. A shared helper accumulates flags until every caller follows a different path. A useful test for reuse is whether a change to one rule would be wrong unless every caller changed with it.

[Martin Fowler](https://martinfowler.com/bliki/OpportunisticRefactoring.html) describes cleaning up as the opportunity arises. [Beck's Tidy First?](https://www.oreilly.com/library/view/tidy-first/9781098151232/) makes timing a design choice. A small change that makes the current work easier to read belongs with the work. A change that needs its own justification, affects unrelated callers, or reopens a settled decision belongs in a separate discussion.

[Pocock's architecture review](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/improve-codebase-architecture/SKILL.md) ranks problems. [Design It Twice](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/codebase-design/DESIGN-IT-TWICE.md) and [Tan's architect](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/architect/SKILL.md) compare solutions. Both steps matter. A maintainer may accept the diagnosis and disagree with the proposed extraction. The [cursor example](shaders.md#when-a-refactor-deserves-its-own-conversation) shows that choice.

## What a passing review means

[Osmani](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/code-review-and-quality/SKILL.md) looks across multiple aspects of quality. [Pocock](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/code-review/SKILL.md) separates the feature promise from repo standards. [Tan](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/interrogate/SKILL.md) treats a reviewer objection as a claim to reproduce. Those practices fit together if the reviewer distinguishes a broken promise, an untested promise, and a design preference.

Flight Deck's [check](../../skills/check/SKILL.md#prove-a-feature) can pass a feature with an unproven criterion. The maintainer then checks it by hand. This means "no confirmed finding" and "every claim verified" are different results. A concise report can lead with the remaining gap, even on a pass. A stricter rule for moving the issue forward would require a separate decision.

After review, [Osmani's release guidance](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/shipping-and-launch/SKILL.md) asks what would reveal a regression and how to undo it. [Tan's shipping playbook](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/poteto-mode/playbooks/shipping.md) can land verified work. Flight Deck stops at human merge approval. The useful lesson for its current scope is to flag changes that are hard to undo before the maintainer merges.

## When an old decision needs another look

[tstack](tstack.md) brings two questions together. Does the change still solve the right problem? Which evidence still holds for this version? A newer commit can invalidate a review. Trying a prototype can invalidate the premise of an issue, even when the code still passes every test.

A catch-up can check the premise against the latest feedback before resuming work. A council can challenge the proposed change before the maintainer publishes it. Once a pull request exists, the watcher can identify stale reviews and outstanding checks. Keeping these jobs separate lets the developer ask for an update without authorizing a push.

## What to change after a mistake

[Pocock's retro](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/retro/SKILL.md) looks at where a session went wrong. [Tan's reflect](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/reflect/SKILL.md) updates existing guidance. [Osmani's evaluations](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/evals/README.md) distinguish recognizing the right request from actually improving the result.

For Flight Deck, a broken import rule belongs in tooling. A stale command belongs in the affected repo. A tendency to lead the developer toward agreement belongs in the conversational skill. Only the last problem calls for a change to how an agent conducts an interview.
