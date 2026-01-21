# gwt - git worktree wrapper
# Install with: make install
# Uninstall with: make uninstall

PREFIX := $(HOME)/.local
BINDIR := $(PREFIX)/bin
BASH_COMPLETION_DIR := $(HOME)/.bash_completion.d
ZSH_COMPLETION_DIR := $(HOME)/.zsh/completions

.PHONY: install uninstall help

help:
	@echo "gwt - git worktree wrapper"
	@echo ""
	@echo "Targets:"
	@echo "  install    Install gwt and completions"
	@echo "  uninstall  Remove gwt and completions"
	@echo ""
	@echo "Locations:"
	@echo "  Binary:          $(BINDIR)/gwt"
	@echo "  Bash completion: $(BASH_COMPLETION_DIR)/gwt"
	@echo "  Zsh completion:  $(ZSH_COMPLETION_DIR)/_gwt"

install: install-bin install-bash-completion install-zsh-completion
	@echo ""
	@echo "Installed gwt successfully."
	@echo ""
	@echo "Make sure the following are in your shell config:"
	@echo ""
	@echo "  # Bash (~/.bashrc):"
	@echo "  source $(BASH_COMPLETION_DIR)/gwt"
	@echo ""
	@echo "  # Zsh (~/.zshrc):"
	@echo "  fpath=($(ZSH_COMPLETION_DIR) \$$fpath)"
	@echo "  autoload -Uz compinit && compinit"
	@echo ""
	@echo "  # Optional cd wrapper (bash or zsh):"
	@echo "  gwtcd() { local t; t=\$$(gwt \"\$$@\") && cd \"\$$t\"; }"

install-bin:
	@mkdir -p $(BINDIR)
	@cp gwt $(BINDIR)/gwt
	@chmod +x $(BINDIR)/gwt
	@echo "Installed $(BINDIR)/gwt"

install-bash-completion:
	@mkdir -p $(BASH_COMPLETION_DIR)
	@cp gwt.bash $(BASH_COMPLETION_DIR)/gwt
	@echo "Installed $(BASH_COMPLETION_DIR)/gwt"

install-zsh-completion:
	@mkdir -p $(ZSH_COMPLETION_DIR)
	@cp _gwt $(ZSH_COMPLETION_DIR)/_gwt
	@echo "Installed $(ZSH_COMPLETION_DIR)/_gwt"

uninstall:
	@rm -f $(BINDIR)/gwt
	@rm -f $(BASH_COMPLETION_DIR)/gwt
	@rm -f $(ZSH_COMPLETION_DIR)/_gwt
	@echo "Uninstalled gwt"
