# Addy Osmani's agent-skills

[Study](README.md) · [addyosmani/agent-skills at `57d90c8b`](https://github.com/addyosmani/agent-skills/tree/57d90c8b288b6d87787e6451f24af6e095ef4488)

The [website](https://skills.addy.ie/skills/) showed 24 skills on December 19, 2026. The source also contains accessibility and constraint skills. This inventory covers all 26. Each last column gives our assessment.

## Choosing and defining work

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`using-agent-skills`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/using-agent-skills/SKILL.md) | Chooses a sequence based on the task and checks for skipped steps. | A bug can start at reproduction. A catalog needn't dictate the order of every change. |
| [`interview-me`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/interview-me/SKILL.md) | Asks one question with a guess, then checks whether it can predict the next answers. | The pacing helps. A guess can shape an answer before the maintainer has words for the problem. |
| [`idea-refine`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/idea-refine/SKILL.md) | Generates alternatives, examines assumptions, and narrows the scope. | Whiteboarding can retain two plausible directions when a prototype leaves the choice open. |
| [`spec-driven-development`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/spec-driven-development/SKILL.md) | Records the goal, constraints, commands, and success criteria. Tracks later changes against the spec. | The change to a requirement matters. Repo commands already have a home in the repo's instructions. |
| [`constraint-driven-development`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/constraint-driven-development/SKILL.md) | Separates measured quality targets from enforced limits and records exceptions. | A measured frame time needs comparable hardware and a workload before it becomes a rule. |
| [`planning-and-task-breakdown`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/planning-and-task-breakdown/SKILL.md) | Orders small tasks by dependency and gives each a way to check completion. | One independently demonstrable behavior makes a useful issue. A file list rarely does. |

## Building and debugging

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`context-engineering`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/context-engineering/SKILL.md) | Organizes persistent instructions and chooses which context to load for a task. | The glossary can name a Scene once. A shader change also needs the repo's rendering guidance. |
| [`source-driven-development`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/source-driven-development/SKILL.md) | Checks framework assumptions against versioned documentation and identifies unsupported claims. | A new dependency call merits a source. The repo can answer how existing callers use it. |
| [`doubt-driven-development`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/doubt-driven-development/SKILL.md) | Asks a fresh reviewer to challenge consequential decisions while work continues. | An experiment can settle a disputed claim before independent review. Repeating every check adds cost. |
| [`api-and-interface-design`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/api-and-interface-design/SKILL.md) | Defines promises, errors, and compatibility before implementing an interface. | A new public prop has callers outside this repo. An internal extraction has a smaller cost. |
| [`frontend-ui-engineering`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/frontend-ui-engineering/SKILL.md) | Plans component state, responsive layouts, interaction states, and accessibility checks. | Focus, touch, and a missing GPU matter alongside the first hover. |
| [`incremental-implementation`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/incremental-implementation/SKILL.md) | Builds a working slice, tests it, verifies the result, and commits it. | This sets the size of a change. The TDD skill can own the order of tests and code. |
| [`test-driven-development`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/test-driven-development/SKILL.md) | Starts with a failing case, implements the smallest fix, and cleans up under passing tests. | A regression test earns its keep when removing the fix makes it fail again. |
| [`debugging-and-error-recovery`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/debugging-and-error-recovery/SKILL.md) | Reproduces a symptom, narrows the cause, and guards against recurrence. | The existing bug flow already separates reproduction from the fix. |
| [`browser-testing-with-devtools`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/browser-testing-with-devtools/SKILL.md) | Drives the page and inspects the DOM, requests, console, and performance traces. | Each observation answers a different question. A quiet console says little about a jump in motion. |

## Reviewing a change

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`code-review-and-quality`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/code-review-and-quality/SKILL.md) | Reviews several aspects of a change and distinguishes severity and structural remedies. | A preference can start a discussion. An Autopilot finding needs a broken rule and a case. |
| [`code-simplification`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/code-simplification/SKILL.md) | Identifies why code exists before simplifying it and checks behavior afterward. | A short wrapper may still enforce a boundary. Its callers reveal whether deleting it helps. |
| [`accessibility-engineering`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/accessibility-engineering/SKILL.md) | Audits an existing interface, fixes violations, and checks the result with tools and manual tests. | Keyboard checks are repeatable. A screen reader result needs a real run. |
| [`security-and-hardening`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/security-and-hardening/SKILL.md) | Starts with threats and trust boundaries, then checks controls at those boundaries. | Review effort belongs where inputs or privileges change. |
| [`performance-optimization`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/performance-optimization/SKILL.md) | Profiles a workload, changes a measured bottleneck, and measures again. | The same scene, resolution, and device make a speed claim interpretable. |

## Shipping and maintenance

| Skill | What the agent does | Implication for Flight Deck |
| --- | --- | --- |
| [`git-workflow-and-versioning`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/git-workflow-and-versioning/SKILL.md) | Splits changes into reversible commits and checks the staged contents. | The flow owns commits. A reusable implementation skill would otherwise conflict with build's separate regression commit. |
| [`ci-cd-and-automation`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/ci-cd-and-automation/SKILL.md) | Orders automated checks and routes failures back to the developer. | A repo's existing CI defines what can run outside an agent session. |
| [`deprecation-and-migration`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/deprecation-and-migration/SKILL.md) | Distinguishes optional upgrades from forced migrations and plans removal. | Whether the maintainer controls all callers determines how quickly an old interface can go. |
| [`documentation-and-adrs`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/documentation-and-adrs/SKILL.md) | Records alternatives, consequences, and drift between code and documentation. | A durable reason can belong in a decision record. Whiteboard preferences can still change. |
| [`observability-and-instrumentation`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/observability-and-instrumentation/SKILL.md) | Chooses signals, instruments runtime behavior, and connects alerts to symptoms. | A library and a hosted app expose different evidence. Service alerts do little for a local rendering defect. |
| [`shipping-and-launch`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/shipping-and-launch/SKILL.md) | Checks rollout, monitoring, and rollback before a release. | A reviewed pull request ends today's Autopilot work. Deployment needs a separate decision. |
