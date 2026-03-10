EMACS ?= emacs
ELPA_DIR ?= $(shell pwd)/elpa

.PHONY: test

test:
	$(EMACS) -Q -batch \
		-L . \
		--eval "(require 'package)" \
		--eval "(add-to-list 'package-archives '(\"melpa\" . \"https://melpa.org/packages/\") t)" \
		--eval "(setq package-check-signature nil package-user-dir \"$(ELPA_DIR)\")" \
		--eval "(package-initialize)" \
		--eval "(unless package-archive-contents (package-refresh-contents))" \
		--eval "(dolist (p '(magit gptel)) (unless (package-installed-p p) (package-install p)))" \
		--eval "(package-activate 'magit)" \
		--eval "(package-activate 'gptel)" \
		-l gptel-magit-tests.el \
		-f ert-run-tests-batch-and-exit
