EMACS ?= emacs

.PHONY: test

test:
	$(EMACS) -Q -batch -L . \
		-l gptel-magit-tests.el \
		-f ert-run-tests-batch-and-exit
