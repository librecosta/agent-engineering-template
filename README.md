# Agent Engineering Template

A practical reference for making software repositories easier for humans and coding agents to understand, modify, and verify.

The model is intentionally small: concise repository context, clear responsibilities, explicit boundaries, reusable skills, and verification through the project's own tools. It is not tied to a particular language, framework, architecture, or coding agent.

## Reference and Skill

This repository maintains two related resources:

- **Reference repository:** demonstrates how engineering context, guidance, examples, decisions, and verification can be organized.
- **[Agent Engineering Foundation Skill](.agents/skills/agent-engineering-foundation/SKILL.md):** reusable guidance for initializing or improving engineering foundations in a real project.

Use the model selectively rather than copying the entire repository. The Skill is maintained here; using it in another repository or globally requires installation or explicit invocation through the agent environment. The project's actual architecture and requirements determine the adaptation.

## Repository Structure

```text
.
├── AGENTS.md
├── .agents/
│   ├── architecture.md
│   ├── design.md
│   ├── playbook.md
│   ├── forbidden.md
│   ├── recommended.md
│   └── skills/
├── examples/
│   └── contracts/
├── docs/decisions/
├── .github/
├── Makefile
└── CHANGELOG.md
```

This is the structure of the reference repository, not a required application layout.

## Agent Context

[AGENTS.md](AGENTS.md) is the concise entry point: project purpose, repository map, guidance, relevant context, and verification. A complex subproject can have a local `AGENTS.md` for context specific to its scope.

| Resource | Purpose |
| --- | --- |
| [Architecture](.agents/architecture.md) | Current system structure, responsibilities, and boundaries |
| [Design](.agents/design.md) | Design intent and authoritative design resources, where relevant |
| [Playbook](.agents/playbook.md) | Actual development, verification, and delivery workflow |
| [Forbidden](.agents/forbidden.md) | Maintainer-defined repository-wide prohibitions |
| [Recommended](.agents/recommended.md) | Maintainer-defined repository-wide preferences |
| [Skills](.agents/skills/) | Reusable workflows for recurring tasks |

Read the repository guidance and load other context according to the task. Keep information in the resource that owns it; source code, configuration, specifications, and tests describe concrete implementation, while design and contracts explain intent and commitments.

### Repository Guidance

`forbidden.md` and `recommended.md` start without rules. Maintainers can add a short numbered Markdown list of real long-term prohibitions or preferences as collaboration experience accumulates. Forbidden entries are explicit constraints; Recommended entries express preferred approaches and allow justified alternatives. Agents may suggest improvements, but permanent guidance is maintained according to the maintainer's intent.

Do not turn every correction or temporary task requirement into a new repository rule.

## Cross-Stack Examples

The [engineering examples](examples/README.md) illustrate different project shapes:

- [Backend](examples/backend.md)
- [Frontend](examples/frontend.md)
- [Full-stack](examples/fullstack.md)
- [Creative Computing](examples/creative-computing.md)
- [Libraries and CLI](examples/libraries-and-cli.md)

They demonstrate useful architectural concerns and verification approaches without supplying application scaffolds or framework dependencies. Use the language and framework's own conventions. Choose monorepos or separate repositories based on actual evolution, ownership, and release needs.

### Contracts

[Contract references](examples/README.md) illustrate [compatibility](examples/contracts/compatibility.md), [data](examples/contracts/data.md), and [upstream](examples/contracts/upstream.md) concerns. Real projects can document other stable boundaries as needed, using `contracts/` or their existing conventions.

Prefer machine-readable specifications and executable checks where they express the contract directly. Preserve real published commitments and production data; do not create speculative compatibility layers for unreleased or retired implementation details.

## Documentation and Decisions

Maintain current architecture, design, workflow, and contract knowledge when it changes. Keep useful research or verification evidence where it has lasting value. Temporary plans and reports need not become permanent documentation.

Use `.local/` for repository-local temporary material when useful. It is ignored by Git. Information needed by other contributors or environments belongs in an appropriate shared resource.

[Architecture Decision Records](docs/decisions/README.md) preserve the rationale of significant decisions. Use Git history for detailed changes rather than turning ADRs or documentation into development logs.

[CHANGELOG.md](CHANGELOG.md) summarizes notable release changes. For small and medium-sized projects, reviewing Git history and relevant diffs before a release is an efficient way to maintain a human-readable changelog. Larger projects may prefer release notes or their existing process.

## Verification

Use the project's existing language, build, and test tools. Prefer a discoverable verification path and reuse its checks in CI when useful. Verification should match the actual change: behavior tests, builds, browser review, runtime checks, or performance measurements where relevant.

This reference repository uses GNU Make, Bash, and Git:

```sh
make help
make setup
make check
```

GitHub Actions runs the same `make check` command. Other projects do not need to adopt Makefile or this repository's verification targets.

## Contributing

Development follows `develop` → pull request → `pre-master` → pull request → `master`. See the [engineering playbook](.agents/playbook.md) for the repository workflow.

Keep the reference model concise and adapt it to real engineering needs. The goal is better collaboration, not more agent-specific infrastructure.

## License

See [LICENSE](LICENSE).
