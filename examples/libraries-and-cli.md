# Libraries and CLI

A reusable library, command-line application, or system utility. A Rust project might use:

```text
project/
├── src/
├── tests/
├── examples/
├── Cargo.toml
├── README.md
└── AGENTS.md
```

Use the language's native project conventions. A Go module or TypeScript package may have a different structure.

## Architecture Focus

Describe the public entry points, internal implementation boundaries, resource ownership, dependencies, and platform assumptions. For command-line tools, identify argument handling, input/output formats, exit behavior, and configuration ownership. For native or embedded components, describe FFI, memory, concurrency, or platform boundaries where applicable.

## Contracts

Preserve [compatibility](contracts/compatibility.md) for interfaces with real consumers and explicit stability commitments, including public functions, flags, output formats, and error behavior. Internal implementation details and unreleased experiments do not need speculative compatibility layers. Persisted formats and external integrations may need their own contracts.

## Verification

Use the native toolchain and real consumer-facing examples. For Rust, relevant commands can include `cargo test`, `cargo fmt --check`, and `cargo clippy`; other languages have their own equivalents. Test observable behavior, boundary cases, and supported platforms when they are part of the project's commitments.

Use Git history to summarize noteworthy release changes when a changelog is valuable to users. Do not create a service or monorepo architecture for a small standalone tool merely to match a reference layout.
