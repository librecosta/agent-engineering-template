# ADR-0003: Adopt a Cross-Stack Reference Model

**Status:** Accepted

**Supersedes:** [ADR-0001](0001-use-monorepo.md)

## Context

The original reference repository demonstrated a monorepo with application, package, migration, and test directories. Its verification required these directories even though the repository contained no actual application. Its default contracts emphasized compatibility, persistence, and upstream integrations.

These are useful concerns for many services but do not represent every frontend, creative computing, library, CLI, or full-stack project. A fixed reference layout also conflicts with adapting engineering foundations to each project's actual needs.

## Decision

Use a documentation-oriented reference repository with concise agent context, explicit maintainer guidance, design knowledge, reusable skills, and executable verification of its own resources.

Replace the empty application layout with lightweight examples organized by project shape. Move generic contract references under the examples, since they are not active contracts of this repository. Let real projects choose their own implementation structure, contracts, and verification tools.

Retain the principle of executable constraints from [ADR-0002](0002-prefer-executable-constraints.md).

## Alternatives Considered

- Keep the original monorepo layout as the default: useful for related applications, but unnecessarily prescriptive for unrelated project shapes.
- Maintain runnable starter projects for each technology stack: more concrete, but introduces framework maintenance unrelated to the reference model's purpose.
- Use lightweight documentation examples: demonstrates relevant choices and boundaries without prescribing or maintaining application scaffolding.

## Consequences

The reference repository can describe a wider range of software projects with less framework-specific maintenance. Examples require judgment when adapted; they are not drop-in application templates. Monorepos remain appropriate when shared context and atomic changes justify them. Actual projects should use the organization that fits their responsibilities and release boundaries.
