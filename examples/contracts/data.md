# Data Contract Example

This is a reference for projects with persistent data or stable data formats. It does not assume that a project has a relational database.

## Scope and Sources

Identify the data owners, consumers, persistence formats, and required lifetime. Database schemas and migrations, file format specifications, queries, types, and generated-code inputs define concrete structures. Document semantic expectations not already expressed by these artifacts.

## Semantics and Integrity

- Define stable identifier meaning and the distinction between missing, null, empty, and zero values where it affects consumers.
- Use a consistent time and precision policy. UTC storage with conversion at presentation boundaries is often useful, but the actual domain determines the policy.
- Keep defaults and invariants consistent. Apply uniqueness, referential integrity, range checks, or equivalent guarantees at the appropriate ownership boundary.
- Keep transaction or atomic-write scope aligned with business or data invariants. Make resource and transaction ownership explicit where relevant.
- When generated data access is used, update its schema/query inputs and regenerate rather than maintaining divergent generated output by hand.

## Evolution

Use the project's schema or format evolution mechanism when existing data must remain usable. Versioned migrations are appropriate for released database schemas; correct released migrations through subsequent changes instead of rewriting applied history. Evaluate backfill, data preservation, rollout, and rollback when real production data or consumers are affected.

Unreleased schemas and explicitly disposable local development data can be redesigned or reset when authorized. Do not create production-style compatibility and migration machinery for data that has no preservation requirement.

## Verification

Verify the actual data invariants and affected reads/writes. For persistence changes with existing data, check migration behavior and affected consumers. Keep concrete definitions and executable checks in the corresponding schema, migration, format, or test resources.
