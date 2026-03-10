# Implementation Plan: Automated CI with GitHub Actions

## Phase 1: Environment Setup and Testing Infrastructure [checkpoint: 7ceeb8c]
### Goal: Ensure the test command is well-defined and works locally.

- [x] Task: Create a `Makefile` to define `make test` as requested. [fce6c6c]
    - [x] Add `test` target that runs Emacs in batch mode with `ert`.
    - [x] Ensure all necessary files (`gptel-magit.el`, `gptel-magit-tests.el`) are loaded.
- [x] Task: Manually verify `make test` works locally. [6f323b1]
- [x] Task: Update `README.org` with a "Testing" section explaining how to run `make test`. [1992169]
- [x] Task: Conductor - User Manual Verification 'Phase 1: Environment Setup and Testing Infrastructure' (Protocol in workflow.md) [7ceeb8c]

## Phase 2: GitHub Action Implementation [checkpoint: 51c2eaa]
### Goal: Create and configure the CI workflow.

- [x] Task: Create `.github/workflows/test.yml`. [51c2eaa]
    - [x] Define triggers for `push` and `pull_request`.
    - [x] Configure the build matrix for Emacs versions (28.1, 28.2, 29.1, snapshot).
    - [x] Add steps to checkout code, setup Emacs, and run `make test`.
- [x] Task: Verify the workflow structure and triggers. [51c2eaa]
- [x] Task: Conductor - User Manual Verification 'Phase 2: GitHub Action Implementation' (Protocol in workflow.md) [51c2eaa]

## Phase 3: Final Verification [checkpoint: 113b0cf]
### Goal: Confirm the CI pipeline is operational on GitHub.

- [x] Task: Commit and push changes to trigger the GitHub Action. [113b0cf]
- [x] Task: Verify the action run status on GitHub. [113b0cf]
- [x] Task: Conductor - User Manual Verification 'Phase 3: Final Verification' (Protocol in workflow.md) [113b0cf]

## Phase: Review Fixes
- [x] Task: Apply review suggestions [3f4f8e8]
