EMACS ?= emacs

.PHONY: test setup

setup:
	$(EMACS) -Q -batch --eval " \
		(require 'package) \
		(add-to-list 'package-archives '(\"melpa\" . \"https://melpa.org/packages/\") t) \
		(package-initialize) \
		(unless (and (package-installed-p 'magit) (package-installed-p 'gptel)) \
		  (package-refresh-contents) \
		  (package-install 'magit) \
		  (package-install 'gptel))"

test: setup
	$(EMACS) -Q -batch -L . \
		--eval "(require 'package)" \
		--eval "(package-initialize)" \
		-l gptel-magit-tests.el \
		-f ert-run-tests-batch-and-exit
