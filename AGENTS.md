# AGENTS.md

## Repository Overview

This repository is a reference for concise, effective collaboration between humans and coding agents. It demonstrates engineering context, repository guidance, architecture, design knowledge, reusable skills, contracts, and executable verification without prescribing an application architecture or technology stack.

It also maintains the source of the Agent Engineering Foundation Skill.

## Technology Stack

The reference repository consists of Markdown documentation, Git, a GNU Make/Bash verification entry point, and GitHub Actions. It is not a runnable application or a framework-specific starter kit.

## Repository Map

- `.agents/` — repository guidance, architecture, design, workflow, and skills.
- `examples/` — illustrative project layouts and engineering contracts; these are references, not active project requirements.
- `docs/decisions/` — significant architectural decisions and their rationale.
- `.github/` — contribution templates and CI.
- `README.md` — public introduction and usage of the reference model.
- `CHANGELOG.md` — notable changes organized by release.
- `Makefile` — verification of this reference repository.

## Repository Guidance

Read [Forbidden](.agents/forbidden.md) and [Recommended](.agents/recommended.md) before making changes. They contain maintainer-defined repository-wide prohibitions and preferences, respectively. Load other context according to the task.

## Context Routing

| Task | Relevant context |
| --- | --- |
| Repository structure or engineering boundaries | [.agents/architecture.md](.agents/architecture.md) |
| Design direction and design resources | [.agents/design.md](.agents/design.md) |
| Development, verification, or delivery workflow | [.agents/playbook.md](.agents/playbook.md) |
| Adapting the model to a project | [examples/README.md](examples/README.md) |
| Significant architectural decisions | [docs/decisions/](docs/decisions/) |
| Reusable agent workflow | [.agents/skills/](.agents/skills/) |

The [Agent Engineering Foundation Skill](.agents/skills/agent-engineering-foundation/SKILL.md) is maintained here for use in other projects as well. Project-specific context and requirements determine how the reference model is applied.

Inspect the relevant source, configuration, tests, or specifications when working on a real implementation. Documentation describes intent and expectations; implementation artifacts and execution results describe actual behavior. Resolve discrepancies in the context of the task rather than silently treating either as universally authoritative.

## Verification

Run `make check` for changes to this reference repository. Integrate on `develop` and use a pull request to deliver to `master`. See the [playbook](.agents/playbook.md) for its development and delivery workflow.
