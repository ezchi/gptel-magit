# Improvement: Async Error Handling

## Critique
The `gptel-magit--request` function passes a callback to `gptel-request` but doesn't explicitly check for errors within that callback.

```elisp
(defun gptel-magit--generate (callback)
  ;; ...
  (gptel-magit--request diff
    :system gptel-magit-commit-prompt
    :context nil
    :callback (lambda (response _info)
                (let ((msg (gptel-magit--format-commit-message response)))
                  (funcall callback msg)))))
```

## Failure Point
If an LLM request fails due to network issues, API errors, or configuration problems:
- The user might see a persistent "Generating..." message without a clear error indication.
- The UI could appear to hang if the callback is never invoked with a successful response.
- The `response` passed to the callback might be `nil` or an error object, potentially causing subsequent formatting functions to crash.

## Suggested Improvement
1. Update the callback logic to check for error status in the `_info` parameter (which `gptel` provides).
2. Use `user-error` or `message` with an error level to inform the user of what went wrong.
3. Potentially provide a temporary buffer with the error details for debugging.
4. Ensure the `Generating...` message is cleared or replaced with an error message.
