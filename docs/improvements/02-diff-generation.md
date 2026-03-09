# Improvement: Hardcoded Diff Generation

## Critique
The `gptel-magit--generate` function currently uses a hardcoded `magit-git-output "diff" "--cached"`.

```elisp
(defun gptel-magit--generate (callback)
  "Generate a commit message for current magit repo.
Invokes CALLBACK with the generated message when done."
  (let ((diff (magit-git-output "diff" "--cached")))
    (gptel-magit--request diff
      :system gptel-magit-commit-prompt
      :context nil
      :callback (lambda (response _info)
                  (let ((msg (gptel-magit--format-commit-message response)))
                    (funcall callback msg))))))
```

## Failure Point
This logic always sends *all* staged changes to the LLM, even if the user is in the process of committing only a subset of files or hunks (e.g., via `magit-commit-create` with specific arguments). 
- If the user is trying to commit a specific hunk of code, the generated commit message will include information from other staged changes, leading to inaccurate or confusing summaries.

## Suggested Improvement
1. Respect the current commit's scope by using Magit's buffer-local variables or function parameters to determine which files/hunks are actually being committed.
2. If `magit-commit-arguments` includes specific files, the diff should be limited to those files.
3. Integrate with Magit's `git-commit-setup-hook` to gain more context about the ongoing commit.
