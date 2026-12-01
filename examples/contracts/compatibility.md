# Compatibility Contract Example

This is a reference for projects with actual consumers of a stable interface, not a compatibility policy for every project.

## Scope

Compatibility may include public library APIs, HTTP/RPC interfaces, CLI flags and exit behavior, configuration, persisted or serialized formats, events, and documented observable behavior. Identify the actual consumers and the stability commitments that apply.

## Semantics and Evolution

- Preserve behavior and meaning within the project's explicit compatibility commitments, not merely type signatures. Defaults, ordering, identifiers, nullability, and error behavior can matter to consumers.
- Make changes to a published contract intentional. Consider affected consumers, migration guidance, deprecation, versioning, and rollout when relevant. Additive evolution can be useful when existing consumers need continuity.
- The compatibility policy can use semantic versioning or another release scheme appropriate to the project.
- Unreleased internal interfaces and explicitly retired implementations may be replaced directly when that is the intended change. An internal interface with real dependent modules may still require coordinated changes. Do not retain adapters, aliases, or fallback paths for hypothetical consumers.

## Sources and Verification

Use the public specification, API definitions, format schemas, and observable behavior tests as appropriate sources. This document should explain stability commitments and semantic expectations rather than repeat every field or function signature.

Verify affected behavior using actual consumers, contract tests, CLI tests, or compatibility checks when valuable. Describe important published changes through the project's release documentation.
