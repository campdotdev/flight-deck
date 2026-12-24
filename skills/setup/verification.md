# Set up project verification

During [setup](SKILL.md), inspect the repo without running commands from it. Look for existing verification skills, contributor guidance, package scripts, tests, and CI checks. Start with an example a user could try. Find how to launch the right version, reach the behavior, and observe the result.

Use clear instructions in the repo directly. Check [local skill paths](configuration.md#project-verification) before reading any candidate. If a suitable skill exists, propose its path in YAML. Keep an existing choice unless the developer wants to change it. Skip this part when there's nothing to add.

## Discover project tools

On each setup that covers verification, compare the configured tools with project dependencies, scripts, local skills, contributor guides, and CI workflows. An installed package alone doesn't establish a check. Trace each candidate to a real command or report. Check whether CI fails on findings or only publishes them.

Show the developer what each new tool checks, when it runs, and which [policy](configuration.md#tool-policies) you recommend. Explain the evidence briefly. Keep existing choices, including `disabled`. Flag missing tools and conflicts without silently replacing settings. When nothing changed, skip the proposal.

Include only selected policies in [the YAML proposal](SKILL.md#4-show-the-proposal). Leave commands in their existing scripts and link to procedures from the local skill when needed. A tool preference alone needs no new skill. Never install tools or edit CI during setup.

For Autopilot, identify which configured command or CI report supplies each result. Flag missing evidence before enabling a required check. Every `prePush` command must pass. Putting an advisory command there could block a push when it reports a warning.

## Create a local skill

When a repeatable procedure would otherwise be hard to discover, offer to capture it. Create a file only if the developer chooses one and approves the proposed contents. Follow the repo's skill layout. For a repo without one, suggest `.agents/skills/verify-<project>/SKILL.md`. Pick a distinct name and check the destination before writing.

Use the folder name for the skill's `name` and describe the project and behavior in `description`. Write only the project-specific steps a fresh session would need.

- Give the working directory, prerequisites, how to recognize the right running version, and how to isolate test data.
- Connect each important behavior to a real example, the action to perform, and the observation that would catch a failure. Link to existing procedures instead of copying them.
- Identify checks that require CI, hardware, or human judgment. Explain how to collect safe evidence and clean up resources the run created.

For a gallery, point the agent to the existing rendering guide for pixel comparisons and the benchmark guide for GPU measurements. Include a specific interaction to replay when a still image misses the failure.

Check the proposed paths and examples against source files. Flag anything untested. Never claim a successful run during setup. Return to [the proposal](SKILL.md#4-show-the-proposal) with the file and YAML changes together.

## Maintain the skill

When a step fails, distinguish stale instructions from a broken product. Confirm the replacement by exercising the same behavior. During authorized implementation, update the affected local skill when the change itself made those steps obsolete and the task permits documentation edits. Preserve unrelated instructions. Leave suspected changes unrecorded until verified.

During direct verification or review, report the discrepancy and the tested correction without editing. If the developer requests maintenance through setup, show the proposed change for approval. Keep one-off results, credentials, and machine-specific paths out of the skill.
