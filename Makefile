SHELL := /usr/bin/env bash

.DEFAULT_GOAL := help

REQUIRED_FILES := \
	README.md \
	AGENTS.md \
	CHANGELOG.md \
	LICENSE \
	.gitignore \
	Makefile \
	.agents/architecture.md \
	.agents/design.md \
	.agents/playbook.md \
	.agents/forbidden.md \
	.agents/recommended.md \
	.agents/skills/agent-engineering-foundation/SKILL.md \
	examples/README.md \
	examples/backend.md \
	examples/frontend.md \
	examples/fullstack.md \
	examples/creative-computing.md \
	examples/libraries-and-cli.md \
	examples/contracts/compatibility.md \
	examples/contracts/data.md \
	examples/contracts/upstream.md \
	docs/decisions/README.md \
	docs/decisions/0001-use-monorepo.md \
	docs/decisions/0002-prefer-executable-constraints.md \
	docs/decisions/0003-adopt-cross-stack-reference-model.md \
	.github/ISSUE_TEMPLATE/bug_report.yml \
	.github/ISSUE_TEMPLATE/feature_request.yml \
	.github/pull_request_template.md \
	.github/workflows/ci.yml

.PHONY: help setup check check-structure check-whitespace

help: ## Show available commands
	@printf "Agent Engineering Template\n\n"
	@printf "Usage:\n  make <target>\n\n"
	@printf "Targets:\n"
	@awk 'BEGIN {FS = ":.*## "}; /^[a-zA-Z0-9_-]+:.*## / {printf "  %-18s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

setup: ## Verify the minimal local toolchain
	@command -v bash >/dev/null 2>&1 || { echo "error: bash is required"; exit 1; }
	@command -v git >/dev/null 2>&1 || { echo "error: git is required"; exit 1; }
	@echo "Local toolchain is ready."

check: check-structure check-whitespace ## Run all repository-wide verification
	@echo "All checks passed."

check-structure: ## Verify reference repository files
	@set -euo pipefail; \
	for file in $(REQUIRED_FILES); do \
		if [[ ! -f "$$file" ]]; then \
			echo "error: required file is missing: $$file"; \
			exit 1; \
		fi; \
	done; \
	echo "Repository structure is valid."

check-whitespace: ## Reject trailing whitespace in tracked and non-ignored untracked text files
	@status=0; \
	git grep --untracked -nI -E $$'[[:blank:]]+\r?$$' -- . || status=$$?; \
	case "$$status" in \
		0) echo "error: trailing whitespace found"; exit 1 ;; \
		1) echo "Whitespace check passed." ;; \
		*) echo "error: git grep failed (exit $$status)" >&2; exit "$$status" ;; \
	esac
