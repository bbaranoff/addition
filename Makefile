# addition - make install: the command addition in BINDIR (symbolic link to this tree)
BINDIR ?= /usr/local/bin

.PHONY: install uninstall check
install:
	install -d $(BINDIR)
	chmod 755 addition.sh
	ln -sfn $(CURDIR)/addition.sh $(BINDIR)/addition
	@echo "addition -> $(BINDIR)/addition"

uninstall:
	case "$$(readlink $(BINDIR)/addition)" in $(CURDIR)/*) unlink $(BINDIR)/addition ;; esac

check:
	bash -n addition.sh
	@echo "syntaxe : ok"
