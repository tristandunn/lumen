install: packages link

link:
	mkdir -p $(HOME)/.claude
	mkdir -p $(HOME)/.claude/commands
	mkdir -p $(HOME)/.local/bin
	ln -sfnv $(shell pwd)/settings.json $(HOME)/.claude/settings.json
	ln -sfnv $(shell pwd)/commands/commit-message.md $(HOME)/.claude/commands/
	ln -sfnv $(shell pwd)/commands/bump-it.md $(HOME)/.claude/commands/
	ln -sfnv $(shell pwd)/commands/review-code.md $(HOME)/.claude/commands/
	ln -sfnv $(shell pwd)/scripts $(HOME)/.claude/scripts
	ln -sfnv $(shell pwd)/sandbox $(HOME)/.local/bin/sandbox
	ln -sfnv $(shell pwd)/scripts/sandbox-usage $(HOME)/.local/bin/sandbox-usage
	ln -sfnv $(shell pwd)/scripts/claude-usage $(HOME)/.local/bin/claude-usage

packages:
	sudo pacman -S --needed --noconfirm bubblewrap libseccomp

.PHONY: install packages link
