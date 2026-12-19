# Matt Pocock's skills

[Study](README.md) · [mattpocock/skills at `6634aff3`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb)

The repo contains 39 skill files. Its main engineering and productivity folders account for 27. The remaining files live under `misc` and `in-progress`. The last column gives our assessment, including where an experiment has little bearing on Flight Deck.

## Understanding the work

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`ask-matt`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/ask-matt/SKILL.md) | Routes a request according to its size, uncertainty, and starting point. | A small change can fit in a conversation. Work that crosses sessions needs a written handoff. |
| [`grill-me`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grill-me/SKILL.md) | Invokes the general interview skill. | A memorable entry point can reuse a skill without duplicating the instructions. |
| [`grilling`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling/SKILL.md) | Groups independent questions into rounds and supplies recommended answers. | Grouping saves turns. Recommendations can make agreement easier than expressing doubt. |
| [`grill-with-docs`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/grill-with-docs/SKILL.md) | Combines the interview with domain modeling. | Recording a settled definition helps. Recording tentative feedback as a decision can mislead a later agent. |
| [`domain-modeling`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/domain-modeling/SKILL.md) | Checks terms against code and examples, then updates the glossary or decision records. | The difference between a mounted scene and a playing scene changes which test is correct. |
| [`research`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/research/SKILL.md) | Investigates a question using primary sources and saves the findings with citations. | A useful answer has a source and a scope. An API claim needs the version it applies to. |
| [`prototype`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/prototype/SKILL.md) | Builds a disposable logic or UI experiment, exposes state, and saves a pointer to the result. | A question about feel needs something to try. Saving every prototype branch adds upkeep. |
| [`wayfinder`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/wayfinder/SKILL.md) | Maps unresolved decisions as linked issues when the work spans many sessions. | This suits a large unknown. A rough idea can stay in conversation while its purpose emerges. |
| [`to-questionnaire`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/to-questionnaire/SKILL.md) | Packages questions for someone outside the conversation with enough context to answer. | Useful when another person actually owns the choice. |
| [`wait-what`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/wait-what/SKILL.md) | Restates a confusing explanation in plain language using the repo's terms. | An agent can do this as soon as confusion appears. |
| [`teach`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/teach/SKILL.md) | Builds lessons around the learner's current understanding and practice. | A good fit for an explicit teaching request. The repo can also require a lesson at a particular step. |

## Planning and building

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`to-spec`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-spec/SKILL.md) | Synthesizes the discussion into a tracker spec with tests and exclusions. | A spec needs to distinguish what the maintainer chose from what the agent inferred. |
| [`to-tickets`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-tickets/SKILL.md) | Splits a spec into independently demonstrable changes with explicit dependencies. | A useful slice can end with one card pausing and resuming. |
| [`triage`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/triage/SKILL.md) | Verifies incoming reports and prepares briefs according to who can take the work. | Flight Deck already adapts the feature brief. A report still needs independent reproduction. |
| [`codebase-design`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/codebase-design/SKILL.md) | Looks for simple interfaces that hide machinery and keep related changes together. | The useful question is how much a caller must understand to make a change. |
| [`implement`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/implement/SKILL.md) | Implements a piece of work, tests, commits, then reviews and fixes it. | The review belongs in the surrounding flow when it has separate authority to judge the change. |
| [`implement-spec`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/implement-spec/SKILL.md) | Schedules independent issues across agents and integrates them on a shared branch. | The factory takes one issue at a time. Shared integration would change its unit of review. |
| [`tdd`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/tdd/SKILL.md) | Agrees on public interfaces, tests one behavior at a time, and defers refactoring to review. | A read-only reviewer leaves a gap unless the author cleans up before handoff. |
| [`diagnosing-bugs`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/diagnosing-bugs/SKILL.md) | Builds a fast reproduction, tests competing causes, instruments the failure, then fixes it. | The bundled fork ends at the failing test. The fix still needs a causal explanation. |
| [`wizard`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/wizard/SKILL.md) | Creates a guided shell session for steps only a person can complete. | Useful when an external setup step actually requires the maintainer. |

## Reviewing and learning

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`code-review`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/code-review/SKILL.md) | Checks the diff against the spec and the repo's standards in separate reviews. | A correct feature can still violate a dependency rule. Those findings need different evidence. |
| [`pr`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/pr/SKILL.md) | Shows what changed, supplies before and after evidence, and assesses reversal cost. | A visual change benefits from a short comparison. The target repo decides what goes in the pull request. |
| [`improve-codebase-architecture`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/improve-codebase-architecture/SKILL.md) | Looks for costly changes and awkward interfaces, illustrates candidates, and ranks them. | Several problem areas differ from several solutions to the same problem. Both choices matter. |
| [`retro`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/retro/SKILL.md) | Uses the session's errors to suggest better checks, tools, or instructions. | A recurring mechanical mistake usually deserves a check in the affected repo. |
| [`handoff`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/handoff/SKILL.md) | Condenses a conversation for a new session with a stated purpose. | The next reader needs open questions and the evidence behind settled choices. |
| [`writing-for-agents`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/writing-for-agents/SKILL.md) | Separates instructions needed on every task from detail loaded on demand. | A short shared rule can point to the repo's full visual test procedure. |
| [`setup-matt-pocock-skills`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/setup-matt-pocock-skills/SKILL.md) | Connects the tracker, triage vocabulary, and domain docs. | Flight Deck already has setup. The two systems need to agree about who owns labels. |

## Miscellaneous

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`git-guardrails-claude-code`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/misc/git-guardrails-claude-code/SKILL.md) | Installs hooks for dangerous Git operations. | The factory already restricts writes through its GitHub helper. |
| [`migrate-to-shoehorn`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/misc/migrate-to-shoehorn/SKILL.md) | Replaces TypeScript test assertions with helpers for partial fixtures. | A fixture migration belongs in a repo that needs it. |
| [`scaffold-exercises`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/misc/scaffold-exercises/SKILL.md) | Builds a consistent set of exercises, solutions, and explanations. | Useful for a course. An occasional teaching session needs less structure. |

## In progress

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`claude-handoff`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/claude-handoff/SKILL.md) | Starts a new agent with the previous conversation's handoff. | Transferring context and starting new work are separate permissions. |
| [`ea`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/ea/SKILL.md) | Delegates work and retains information across requests. | A project decision needs a source a future maintainer can inspect. |
| [`loop-me`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/loop-me/SKILL.md) | Interviews a user about the repeated work a new workflow should perform. | A history of similar sessions makes a better starting point than a hypothetical flow. |
| [`perfect-docs`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/perfect-docs/SKILL.md) | Organizes learning and reference pages and checks their code examples. | A checkable example helps a library more than repeating the same fact in several guides. |
| [`setup-ts-deep-modules`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/setup-ts-deep-modules/SKILL.md) | Enforces package entry points with dependency rules. | An existing import rule can already protect the same boundary. |
| [`software-factory`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/software-factory/SKILL.md) | Defines tasks, runs, and services for a factory. | Flight Deck's own glossary already names the roles that matter here. |
| [`writing-beats`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/writing-beats/SKILL.md) | Orders material so the reader meets each idea before relying on it. | This can help explain a difficult design choice. |
| [`writing-fragments`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/writing-fragments/SKILL.md) | Collects observations before imposing an outline. | Exploration can leave useful fragments without producing a decision. |
| [`writing-shape`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/in-progress/writing-shape/SKILL.md) | Turns collected material into a structured article. | A long article is rarely the right output for a coding session. |
