# Frontend

A web application, interactive tool, or frontend library. A TypeScript application might use a layout like this, depending on its framework:

```text
project/
├── src/
│   ├── pages/
│   ├── features/
│   ├── components/
│   └── styles/
├── public/
├── package.json
├── AGENTS.md
└── .agents/
```

## Architecture Focus

Describe routing, feature responsibilities, shared UI, state ownership, browser storage, and computation boundaries. Keep reusable capabilities with their actual owners; avoid placing unrelated domain logic in shared components. Move costly processing off the main thread when measurement or workload justifies it, and document Worker/WASM communication and resource lifecycles where present.

Follow the framework's actual server/client and rendering model if applicable. Do not add a state library, a service layer, or a universal component abstraction without a concrete reason.

## Design Context

A concise design document can describe:

- Design direction, visual hierarchy, typography, color, spacing, and layout intent.
- Shared components, theme behavior, responsive layouts, interaction states, and motion.
- References to actual tokens, styles, component code, a gallery, and relevant visual examples.

For example, a tool-oriented interface may favor unobtrusive surfaces, consistent controls, and clear input/output areas. A borderless visual direction can still retain functional boundaries such as focus indicators or file drop zones. This is an illustrative product choice, not a universal style requirement.

Keep concrete token values and component APIs in their authoritative resources. Extend shared components when their semantics are shared; retain local components when they represent genuinely different interactions.

## Contracts and Verification

Stable file formats, browser storage, worker message protocols, supported environments, and public interfaces may need contracts when actual consumers depend on them. Define only the boundaries the project has.

Use the existing package manager, type checking, linting, tests, and production builds. Verify affected UI in a browser when visual or interaction behavior changes; screenshots, keyboard behavior, and responsive layouts can be useful evidence. Measure bundle cost, loading, main-thread work, or memory when optimizing those concerns.
