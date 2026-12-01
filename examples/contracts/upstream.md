# Upstream Contract Example

This is a reference for external services, APIs, SDKs, protocols, remote schemas, or other dependencies whose behavior materially affects the project. It is not an inventory of all dependencies.

## Scope and Assumptions

Identify the upstream's role, the behavior the project depends on, and the integration boundary. Refer to actual specifications, supported versions, or observed behavior. Distinguish documented guarantees from assumptions about undocumented or unstable behavior.

## Integration Semantics

- Validate external data and isolate material upstream-specific assumptions at the relevant boundary. Avoid spreading incidental response shapes through unrelated domain logic.
- Preserve error provenance when it matters for correctness or operation. Parsing failures should be visible when silent partial results could corrupt downstream meaning.
- Identify the owners of timeouts, cancellation, retries, and rate-limit handling when the integration needs them. Consider idempotency and the upstream's limits before retrying side-effecting operations.
- When upgrading a material upstream, examine relevant changes, affected adapters, and actual consumers. Update assumptions that no longer hold.

## Sources and Verification

Keep concrete versions in dependency manifests and lockfiles, and concrete interfaces in the appropriate specifications or types. Document only meaningful integration assumptions here.

Use fixture-based parsing tests, adapter tests, contract tests, or appropriate integration tests to verify the behavior on which the project relies. Avoid adding speculative adapters or fallback providers without an actual integration need.
