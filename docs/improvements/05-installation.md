# Improvement: Installation Side Effects

## Critique
The `gptel-magit-install` function modifies global keymaps and Magit's transient prefixes directly.

```elisp
(defun gptel-magit-install ()
  "Install gptel-magit functionality."
  (define-key git-commit-mode-map (kbd "M-g") 'gptel-magit-generate-message)
  (transient-append-suffix 'magit-commit #'magit-commit-create
    '("g" "Generate commit" gptel-magit-commit-generate))
  (transient-append-suffix 'magit-diff #'magit-stash-show
    '("x" "Explain" gptel-magit-diff-explain)))
```

## Failure Point
This design makes it difficult to "uninstall" the package's features or toggle them on and off without restarting Emacs. 
- It also permanently modifies `git-commit-mode-map` and the Magit transients, which might interfere with other packages or a user's own customizations.
- It doesn't follow the Emacs convention of using a minor mode for feature sets.

## Suggested Improvement
1. Implement a global minor mode called `gptel-magit-mode`.
2. Move the keybinding and transient adjustments into the mode's activation logic.
3. Ensure that turning the mode off reverts all changes (using `transient-remove-suffix`).
4. This allows users to easily toggle `gptel-magit` and provides a cleaner, more idiomatic interface for integration.
