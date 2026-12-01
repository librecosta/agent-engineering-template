# Backend

A service, API, gateway, or data-processing system. The following Go layout is one possible example, not a required architecture:

```text
project/
├── cmd/
├── internal/
├── migrations/       # When persistent schema changes exist
├── go.mod
├── AGENTS.md
└── .agents/
```

## Architecture Focus

- Describe entry points, application or domain responsibilities, and integration boundaries.
- Keep business semantics and transport concerns distinct where that separation provides value. Avoid adding layers solely to match a pattern.
- Identify data ownership, transaction boundaries, query or persistence mechanisms, and schema evolution.
- For external services or data collection, identify adapters, scheduling, rate limits, error semantics, and retry ownership when relevant.
- For concurrent or long-running processes, describe cancellation, shutdown, and resource lifecycle where they matter.

## Context and Contracts

Architecture can point to actual handlers, domain modules, schemas, queries, and configuration. A repository without a distinct product design concern does not need a design document.

Add [data](contracts/data.md), [upstream](contracts/upstream.md), or [compatibility](contracts/compatibility.md) contracts when real persistence, integration, or consumers depend on them. Use actual schema and API specifications rather than duplicating field definitions in prose.

## Verification

Use the existing language and project tools, such as `go test ./...`, `go vet ./...`, integration tests, and application builds. For database changes, verify the applicable schema and migration behavior; for integrations, test the assumptions at the boundary. Measure latency, throughput, query cost, or storage growth when relevant to the task.

Do not introduce service/repository abstractions, database tooling, or compatibility layers solely because they appear in this example.
