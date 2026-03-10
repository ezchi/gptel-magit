EMACS ?= emacs

.PHONY: test setup

setup:
	$(EMACS) -Q -batch --eval " \
		(require 'package) \
		(setq package-user-dir (expand-file-name \"elpa\" default-directory)) \
		(setq package-check-signature nil) \
		(setq url-http-attempt-keepalives nil) \
		(setq package-archives '((\"melpa\" . \"https://melpa.org/packages/\") (\"gnu\" . \"https://elpa.gnu.org/packages/\"))) \
		(condition-case err \
			(progn \
				(package-initialize) \
				(package-refresh-contents) \
				(package-install 'magit) \
				(package-install 'gptel)) \
			(error (message \"Error during setup: %s\" (error-message-string err)) (kill-emacs 1)))"

test: setup
	$(EMACS) -Q -batch -L . \
		--eval "(require 'package)" \
		--eval "(setq package-user-dir (expand-file-name \"elpa\" default-directory))" \
		--eval "(package-initialize)" \
		--eval "(package-activate-all)" \
		-l gptel-magit-tests.el \
		-f ert-run-tests-batch-and-exit
