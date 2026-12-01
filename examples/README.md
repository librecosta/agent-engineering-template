# Engineering Examples

These examples illustrate how to apply the reference model to different project shapes. They are independent references, not required directory layouts, complete applications, or additional rules for the reference repository.

| Example | Focus |
| --- | --- |
| [Backend](backend.md) | Services, persistence, transactions, external integrations |
| [Frontend](frontend.md) | UI, features, state, styling, browser computation |
| [Full-stack](fullstack.md) | Application boundaries, client/server contracts, deployment |
| [Creative Computing](creative-computing.md) | Rendering, simulation, audio, GPU/WASM, experiments |
| [Libraries and CLI](libraries-and-cli.md) | Public interfaces, behavior, portability |

Contract references:

- [Compatibility](contracts/compatibility.md) — actual consumers and published commitments.
- [Data](contracts/data.md) — persistent data, formats, and migration semantics.
- [Upstream](contracts/upstream.md) — external behavior and integration assumptions.

Start with the project's real architecture and existing tools. Create agent context, design resources, contracts, and reusable skills only where they resolve a concrete need. A project can combine concerns from several examples without copying their layouts.
