# Specification: Automated CI with GitHub Actions

## Overview
Implement a GitHub Action to automatically run the test suite for `gptel-magit` on every push and pull request. This ensures code quality and prevents regressions before merging into the main branch.

## Functional Requirements
- **Triggering Events:** The CI should run on:
  - Every `push` to any branch.
  - Every `pull_request` targeting the `main` (or default) branch.
- **Environment:**
  - Run on `ubuntu-latest`.
  - Use a matrix to test against multiple Emacs versions (default: `28.1`, `28.2`, `29.1`, `snapshot`).
- **Test Execution:**
  - Install dependencies (`magit`, `gptel`, `git-commit`).
  - Run the `ert` tests defined in `gptel-magit-tests.el`.
  - Use `make test` as the entry point for testing (if applicable) or a direct Emacs batch command.
- **Documentation:**
  - Update `README.org` with clear instructions on how to run tests locally using the new infrastructure.

## Non-Functional Requirements
- **Speed:** CI should complete within a few minutes.
- **Reliability:** Tests should be idempotent and not depend on external API keys (mocking `gptel` if necessary).

## Acceptance Criteria
- [ ] A `.github/workflows/test.yml` file exists.
- [ ] The CI pipeline successfully triggers on push.
- [ ] The CI pipeline runs tests against multiple Emacs versions.
- [ ] The CI status is reported back to GitHub (green/red).
- [ ] `README.org` contains a "Testing" section with local execution steps.

## Out of Scope
- Integration with external LLM services (tests must use mocks).
- Deployment to MELPA or other package repositories.
