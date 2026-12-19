# Sources and scope

[Study](README.md) · [Engineering choices](practices.md) · [Shaders examples](shaders.md)

The study uses source snapshots from December 19, 2026. Each inventory links to the exact files reviewed. The source columns summarize the instructions. The implications and proposed trial are the author's interpretation.

| Collection | Revision | Scope |
| --- | --- | --- |
| [Addy Osmani](osmani.md) | [`57d90c8b`](https://github.com/addyosmani/agent-skills/tree/57d90c8b288b6d87787e6451f24af6e095ef4488) | All 26 files named `SKILL.md` under `skills`. |
| [Matt Pocock](pocock.md) | [`6634aff3`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb) | All 39 under `skills`. The split is 20 engineering, 7 productivity, 3 miscellaneous, and 9 in progress. |
| [Lauren Tan](tan.md) | [`37a77f76`](https://github.com/cursor/plugins/tree/37a77f767cd0a409a746e00bff005f6a9166d218/pstack) | All 60 under `pstack/skills` plus 3 under Benny. The 22 playbooks have separate entries. Other Cursor plugins fall outside the study. |
| [Flight Deck](https://github.com/campdotdev/flight-deck/tree/290b8e9d8d1f7759cf84645ca49d6202a7f22457) | `290b8e9d` | Existing flows, sample repo record, brief, glossary, and fork history. |
| [Shaders](https://github.com/campdotdev/shaders/tree/8c0dd8a28a9a7d74290ac1418cac2ee24265ab56) | `8c0dd8a2` | Repo instructions, repo record, source, and tests. The case study also links to issues in the maintainer's Linear workspace. |

A file counts once even if it delegates to another skill. The inventory covers 128 skill files. Commands, supporting references, agent definitions, and playbooks do not add to that count. The [Osmani site](https://skills.addy.ie/skills/) had a different catalog at review time. The Git revisions above determine coverage.

The review examined the skill definitions and selected supporting files. It gives more space to decisions that change how Flight Deck would work. It does not measure skill effectiveness, test model behavior, or audit every script. The literature links in [Engineering choices](practices.md) identify the articles, author pages, and publisher summaries used for comparison. They do not imply that every skill author drew from each book.

The maintainer's preferences come from the design conversation. The examples distinguish those preferences from proposal details and existing repo rules. Some source links require access to Shaders or Linear.

## Inventory counts

The following commands reproduce the counts inside each source checkout at the revision shown. The file lists come from Git, so untracked and generated files stay out of the count.

### Osmani and Pocock

```sh
git ls-tree -r --name-only HEAD -- skills | grep '/SKILL.md$' | wc -l
```

The following command groups Pocock's skills by directory.

```sh
git ls-tree -r --name-only HEAD -- skills | grep '/SKILL.md$' | cut -d/ -f2 | sort | uniq -c
```

### Tan

```sh
git ls-tree -r --name-only HEAD -- pstack/skills | grep '/SKILL.md$' | wc -l
git ls-tree -r --name-only HEAD -- pstack/skills | grep '/principle-[^/]*/SKILL.md$' | wc -l
git ls-tree -r --name-only HEAD -- pstack/automations/benny | grep '/SKILL.md$' | wc -l
git ls-tree -r --name-only HEAD -- pstack/skills/poteto-mode/playbooks | grep '\.md$' | wc -l
```

### Flight Deck inventory entries

Each inventory row links directly to a skill definition or a playbook. These commands count the two kinds of rows in this repo.

```sh
grep -h '^| .*SKILL.md)' docs/research/{osmani,pocock,tan}.md | wc -l
grep '^| .*playbooks/.*\.md)' docs/research/tan.md | wc -l
```
