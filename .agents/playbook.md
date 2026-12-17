# Engineering Playbook

## Development

Read the repository guidance and relevant task context. Work from the current implementation or documentation and keep the change proportional to the intended outcome.

Use the repository's existing tools. Run `make setup` if the local verification environment needs to be checked, and `make check` to verify changes. Review affected references and the final diff before delivery, and describe any relevant checks that were not run.

## Branching and Delivery

Use `develop` for development and integration. Open one pull request from `develop` to `master` and verify its scope and checks before merging. The merged commit on `master` is the delivery baseline.

```text
develop -> PR -> master
```

A merge does not require a tag or a GitHub Release. Projects adopting this template may document a different workflow when their delivery needs warrant it.

Follow the requested delivery scope. A change prepared for local review remains in the working tree until the maintainer requests further delivery.

## Local Workspace

Use `.local/` when repository-local temporary material is useful, such as implementation drafts, audits, screenshots, logs, or raw experiment results. The directory is ignored by Git and can be organized according to the task.

Keep durable project knowledge in tracked documentation or other existing shared resources. Local material is not automatically available to other machines or agents.

## Documentation and Releases

Update current documentation when a change makes it inaccurate. Consolidate redundant knowledge and remove obsolete working material when it no longer has independent value. Record significant decisions using the existing ADR convention when appropriate.

Before a release, use Git history since the previous release and relevant diffs to summarize notable changes in `CHANGELOG.md`. Keep existing release history and group new changes under the actual release being prepared. Routine development does not require a changelog entry for every change.
