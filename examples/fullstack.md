# Full-stack

A product with client and server responsibilities, potentially including several applications. This is one possible monorepo layout:

```text
project/
├── apps/
│   ├── web/
│   ├── admin/
│   └── server/
├── packages/
├── contracts/        # Where stable cross-system contracts exist
├── AGENTS.md
└── .agents/
```

A single full-stack framework can use its native layout instead. Separate repositories may be appropriate when applications or services have independent releases, ownership, access, or licensing boundaries.

## Architecture Focus

- Identify client and server execution environments, application responsibilities, and deployment boundaries.
- Describe ownership of domain models, data, authentication, permissions, and cross-application capabilities.
- Keep server-only secrets and privileged operations on the appropriate side of the trust boundary.
- Share types, schemas, or behavior when the applications truly depend on the same semantics. Avoid coupling independent release units through incidental implementation details.
- Describe region, localization, or platform differences if they affect the actual system.

## Context and Contracts

Root agent context can route to local `AGENTS.md` files for complex applications with distinct workflows or runtime boundaries. A shared design context may refer to common UI resources while allowing different application experiences.

Document stable APIs, data semantics, protocols, runtime expectations, and security or regional boundaries where actual consumers rely on them. Machine-readable specifications, types, and integration tests can carry much of this information.

## Verification

Use each application's native checks and builds. Add integration checks across actual client/server or package boundaries as needed. Verify affected deployment targets and region-specific behavior rather than assuming a successful build in one environment validates all others.

A monorepo is useful when atomic changes and shared context outweigh the coordination costs. It is not permission for unrestricted dependencies or a requirement for agent collaboration.
