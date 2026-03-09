# Improvement: Brittle Diff Extraction

## Critique
The `gptel-magit-diff-explain` function uses `buffer-substring` on the current section.

```elisp
(defun gptel-magit-diff-explain ()
  "Ask for an explanation of diff at current section."
  (interactive)
  (when-let* ((section (magit-current-section))
              (start (oref section content))
              (end (oref section end))
              (content (buffer-substring start end)))
    (gptel-magit--do-diff-request content)))
```

## Failure Point
This is a brittle way to extract a diff for several reasons:
- Magit buffers include UI-specific formatting (e.g., line numbers, symbols, and Magit's own overlays) that might not be part of the raw diff.
- If the section is collapsed, `content` might be incomplete or `nil`.
- Some Magit sections might not contain raw diff content in a format that LLMs expect.

## Suggested Improvement
1. Use Magit's built-in section handling (e.g., `magit-diff-file-section` or `magit-diff-hunk-section`) to determine the *value* of the section (e.g., the file name or hunk range).
2. Use `magit-git-output` or `magit-git-insert` to generate a fresh, clean diff based on that section's metadata.
3. This ensures the LLM receives only valid, raw Git diff output without any UI noise.
