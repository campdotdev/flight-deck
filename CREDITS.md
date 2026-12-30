# Credits

I built Flight Deck so I could use my favorite parts of these projects together.

## Influences

[Refine](skills/refine/SKILL.md) combines two approaches to interviewing. Addy Osmani's [`interview-me`](https://github.com/addyosmani/agent-skills/blob/57d90c8b288b6d87787e6451f24af6e095ef4488/skills/interview-me/SKILL.md) asks one question at a time. Matt Pocock's [`grilling`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling/SKILL.md) tracks which decisions depend on earlier answers. In Flight Deck, each answer can change which question comes next or settle several questions at once.

[Panel](skills/panel/SKILL.md) takes its three independent reviewers from Theo Browne's [`council`](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/council/SKILL.md). Lauren Tan's [`interrogate`](https://github.com/cursor/plugins/blob/37a77f767cd0a409a746e00bff005f6a9166d218/pstack/skills/interrogate/SKILL.md) inspired how the lead checks their findings. One failure the lead can reproduce outweighs two approvals.

- The one-page summary in `idea-refine` from [Osmani's Agent Skills](https://github.com/addyosmani/agent-skills) influenced how [shape](skills/shape/SKILL.md) records the chosen direction, what's out of scope, and which questions remain open.
- [Project-knowledge](skills/project-knowledge/SKILL.md) draws on `domain-modeling` from [Pocock's skills](https://github.com/mattpocock/skills) to check the project's glossary and architectural decisions against the code.
- [Tan's pstack](https://github.com/cursor/plugins/tree/37a77f767cd0a409a746e00bff005f6a9166d218/pstack) pairs `technical-writing` with a separate editing pass, `unslop`. Flight Deck pairs [technical-writing](skills/technical-writing/SKILL.md) with [plain-english](skills/plain-english/SKILL.md).
- [Browne's tstack](https://github.com/t3dotgg/tstack) inspired [catch-up](skills/catch-up/SKILL.md) to ask whether the work still matters. Flight Deck leaves the branch untouched and lets you decide whether to continue.

The [research notes](docs/research/README.md) compare the approaches and link to the [exact revisions studied](docs/research/sources.md).

## Forked skills

Flight Deck includes two forks of [`mattpocock/skills` at `49dd158`](https://github.com/mattpocock/skills/tree/49dd158d1076134a641b33efb035946536778336). Each file opens with a comment naming the source and explaining what changed.

| Flight Deck | Original | What changed |
| --- | --- | --- |
| [`brief`](skills/brief/SKILL.md) | [`triage/AGENT-BRIEF.md`](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/triage/AGENT-BRIEF.md) | The brief goes in the issue description. Each acceptance criterion names how to prove it. |
| [`reproducing-bugs`](skills/reproducing-bugs/SKILL.md) | [`diagnosing-bugs/SKILL.md`](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/diagnosing-bugs/SKILL.md) | The skill stops at a failing test. [Build](skills/build/SKILL.md) commits that test before starting the fix. |

Flight Deck bundles no unchanged copies of other skills. If you list `tdd` in an [Autopilot slot](README.md#choose-skills-for-the-repo-record), Flight Deck reads your installed copy.

## License notices

Flight Deck uses the MIT license. The notices below cover the four upstream projects, which share the same license text.

```text
MIT License

Copyright (c) 2025 Addy Osmani
Copyright (c) 2026 Matt Pocock
Copyright (c) 2026 Lauren Tan
Copyright (c) 2026 Theo Browne

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
