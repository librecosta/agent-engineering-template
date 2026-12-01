# Architecture

## System Overview

This repository has two complementary responsibilities:

- A reference model that shows how to organize engineering context and verification.
- The maintenance source of a reusable Agent Engineering Foundation Skill.

It contains documentation and verification tooling, not an application runtime, domain service, database, or UI component library.

## Boundaries and Responsibilities

| Area | Responsibility |
| --- | --- |
| `AGENTS.md` and `.agents/` | Current repository context and reusable agent workflows |
| `examples/` | Illustrative layouts and contracts for different project shapes |
| `docs/decisions/` | Rationale and history of significant decisions |
| `Makefile` | Executable checks for the reference repository |
| `.github/` | Contribution and CI entry points |

The root agent context describes this repository. Examples illustrate possible approaches for other projects; they do not impose requirements on the reference repository or on projects adopting the Skill.

## Reference Model

Projects should describe their actual architecture: module responsibilities, dependency direction, state and resource ownership, important data or control flows, and runtime lifecycles where relevant. Follow the project and its language or framework rather than imposing a universal directory structure or application layering model.

Closely related components can share a repository when they frequently evolve together. Independent release, access, licensing, or lifecycle boundaries can justify separate repositories. Shared foundations should follow common semantics and real evolution needs rather than superficial code similarity or speculative reuse.

## Sources and Evolution

The current files and executable checks describe the reference repository as it exists. Decision records explain the rationale behind its evolution. The project-shape examples provide more specific guidance without defining a required architecture.

See [Engineering Examples](../examples/README.md) and [Architecture Decision Records](../docs/decisions/README.md).
