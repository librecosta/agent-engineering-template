---
name: agent-engineering-foundation
description: Establish or improve human-agent engineering foundations when initializing a project or restructuring repository context, AGENTS.md, guidance, skills, architecture and design documentation, or verification tooling.

---

# Agent Engineering Foundation

Make the repository easy for humans and coding agents to understand, modify, and verify. Keep context small, knowledge discoverable, and engineering practices grounded in the actual project.

Reference: [LibreCosta Agent Engineering Template](https://github.com/librecosta/agent-engineering-template). Use its project-shape and contract examples when useful; this skill is self-contained and does not require cloning the reference repository.

## Adapt to the project

1. Inspect existing instructions, repository structure, implementation, configuration, documentation, and verification tools relevant to the task.
2. Identify the context, engineering boundaries, or workflows that need improvement. Reuse existing resources and conventions rather than creating parallel ones.
3. Establish or update the relevant foundations below. For a new project, follow its language and framework conventions; for an existing project, consolidate useful knowledge and retain what still serves a purpose.
4. Verify the affected resources and commands, review the changes, and summarize the resulting structure and any relevant verification limits. Follow the requested scope of work and delivery.

Ordinary feature work does not require repository-wide governance. Apply the model selectively, not as a mandatory directory layout or completion checklist.

## Repository context

Use `AGENTS.md` as the concise entry point: project purpose, important technologies and directories, repository guidance, task-specific context links, and actual verification commands. Add scoped `AGENTS.md` files only where a subproject needs distinct context.

Use `.agents/` (or an existing equivalent) to separate these responsibilities:

| Resource                 | Responsibility                                               |
| ------------------------ | ------------------------------------------------------------ |
| `forbidden.md`           | Maintainer-defined repository-wide prohibitions              |
| `recommended.md`         | Maintainer-defined repository-wide preferences               |
| `architecture.md`        | Actual system structure, responsibilities, boundaries, and runtime model |
| `design.md`              | Design intent, visual and interaction language, and creative direction |
| `playbook.md`            | Project-specific development, verification, and delivery workflow |
| `skills/<name>/SKILL.md` | Reusable workflows for recurring repository-specific tasks   |

When establishing this guidance model, create missing `forbidden.md` and `recommended.md` with just `# Forbidden` and `# Recommended`, respectively, unless the maintainer has supplied lasting rules. Use short numbered Markdown lists as guidance accumulates. Preserve existing valid rules and preferences. Forbidden entries are explicit constraints; Recommended entries express preferences and allow justified alternatives. The maintainer controls permanent guidance; propose changes rather than turning task-specific corrections into standing rules.

Route agents from `AGENTS.md` to both guidance files before changes and to other resources according to the task. Architecture and playbook documents are useful when the project has distinct context to explain; create design context when the project has meaningful visual, interactive, or creative concerns. Link to existing detailed resources rather than duplicating them. Extract repository skills from real recurring workflows; do not copy this foundation skill into every project by default.

## Architecture and design

Describe actual responsibilities, dependencies, state and resource ownership, data and control flows, and lifecycles where relevant. Choose the layout that fits the project; monorepos suit closely related components that evolve together, while independent release, access, licensing, or lifecycle boundaries can justify separate repositories.

Frontend and full-stack projects may need feature, shared UI, state, computation, and client/server boundaries. Graphics, games, media, and WASM projects may need rendering or processing pipelines, time models, resource ownership, and platform lifecycles. Services, libraries, and CLI tools may need domain, persistence, integration, or public-interface boundaries. These are relevant concerns, not prescribed layers.

Keep design intent in the design context and concrete parameters in their authoritative resources: tokens, styles, shared components, galleries, scene specifications, shaders, audio systems, or other real implementation assets. Share foundations where semantics and evolution are genuinely shared; avoid speculative abstractions. Changes should be proportional to the intended outcome, including complete replacement of obsolete implementations when a redesign calls for it.

## Contracts and authority

Document stable boundaries with actual consumers or requirements in `contracts/` or the existing equivalent. Examples include published interfaces, persistent data, external integrations, runtime constraints, file formats, and worker protocols. Keep semantic agreements in prose and concrete structures in schemas, types, specifications, migrations, or source as appropriate. Create contracts only when they have a real purpose.

Distinguish current behavior from intended behavior: code, configuration, and execution results show what the system does; design, contracts, and architectural decisions describe what it should do and why. When these disagree, resolve the discrepancy in the context of the task rather than silently treating either as universally authoritative. Change generated artifacts through their source and generator.

Preserve actual compatibility commitments and production data. Unreleased or retired internal structures do not require speculative compatibility layers, migrations, or fallback paths. Add validation and resilience at real boundaries, not for imagined consumers or unsupported environments.

## Verification

Use the project's existing toolchain and a discoverable verification path. Prefer executable checks for meaningful constraints; reuse the same checks locally and in CI where practical. Do not introduce a build wrapper, test framework, or CI workflow merely to match the reference.

Choose checks that establish the affected behavior: tests, type checking, builds, runtime or browser review, and reproducible measurements where relevant. A successful build is not proof of visual quality or performance. When optimizing performance, measure before and after under comparable conditions. Report what was actually verified and any important gaps.

## Documentation and history

Maintain concise, current knowledge; place each fact or decision in its appropriate source. Consolidate overlapping documentation and remove obsolete working material after retaining anything of lasting value. Use ADRs or the project's equivalent for significant decisions whose reasoning matters; retain their history rather than rewriting it.

Use `.local/` for temporary repository-local plans, audits, screenshots, or experiments when useful, and ensure it is ignored by Git. Keep durable or shared knowledge in tracked documentation or other existing shared resources. Use handoff notes only when ongoing work needs them.

For small and medium-sized projects, prefer a human-readable `CHANGELOG.md` when it adds value. At release preparation, review Git history since the previous release and relevant diffs, summarize notable changes, and preserve existing release history. Record this release workflow in the project playbook when applicable. Routine changes do not require changelog entries. Larger projects can use release notes or their existing process.

## Result

Leave a repository where a new agent can find the relevant implementation, understand the intended boundaries and design, follow maintainer guidance, and verify its work without reading unnecessary documents. Prefer useful, maintained context over more agent infrastructure.