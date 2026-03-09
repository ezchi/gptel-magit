# Improvement: Commit Message Formatting

## Critique
The current `gptel-magit--format-commit-message` function uses `fill-region` on the entire message with `git-commit-summary-max-length`.

```elisp
(defun gptel-magit--format-commit-message (message)
  "Format commit message MESSAGE nicely."
  (with-temp-buffer
    (insert message)
    (text-mode)
    (setq fill-column git-commit-summary-max-length)
    (fill-region (point-min) (point-max))
    (buffer-string)))
```

## Failure Point
This approach mangles the distinction between the subject line and the message body. 
- If the LLM provides a long body, it will be wrapped at the (usually much shorter) summary length (e.g., 50-70 characters), potentially breaking formatting or lists within the body.
- It doesn't ensure the blank line between the subject and the body if the LLM fails to provide it.
- Subject lines might be wrapped onto multiple lines, which is non-standard for Git.

## Suggested Improvement
1. Separate the first line (subject) from the rest (body).
2. Avoid filling the subject line; instead, perhaps truncate it or warn the user.
3. Use a larger `fill-column` (e.g., 72) for the body.
4. Ensure exactly one blank line between the subject and the body.
5. Better yet, use `git-commit-setup-check-buffer` or similar utilities from Magit to validate the final structure.
