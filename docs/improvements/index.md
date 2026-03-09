# Potential Improvements for gptel-magit

This directory contains a set of identified improvements for the `gptel-magit` package, documented for future implementation.

## List of Improvements

1.  [01-formatting.md](./01-formatting.md) - **Naive Commit Message Formatting**
    Addresses issues with `fill-region` mangling subject/body distinction.
2.  [02-diff-generation.md](./02-diff-generation.md) - **Hardcoded Diff Generation**
    Respects current commit scope and specific file/hunk selections.
3.  [03-diff-extraction.md](./03-diff-extraction.md) - **Brittle Diff Extraction**
    Utilizes Magit's section metadata for cleaner, more reliable diff extraction.
4.  [04-error-handling.md](./04-error-handling.md) - **Async Error Handling**
    Provides clear feedback to the user on LLM request failure.
5.  [05-installation.md](./05-installation.md) - **Installation Side Effects**
    Improves integration by using an idiomatic minor mode.
