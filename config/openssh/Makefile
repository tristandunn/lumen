install: packages link service

link:
	mkdir -p $(HOME)/.ssh
	ln -sfnv $(shell pwd)/config $(HOME)/.ssh/config
	mkdir -p $(HOME)/.config/environment.d
	ln -sfnv $(shell pwd)/ssh-agent.conf $(HOME)/.config/environment.d/ssh-agent.conf

packages:
	sudo pacman -S --needed --noconfirm openssh

# Socket activation starts the agent on first use, so nothing runs until needed.
# The GNOME keyring and GnuPG agents are turned off because a second agent
# exporting its own SSH_AUTH_SOCK would silently replace this one. The GnuPG
# socket is static and has no install section, so masking is the only way.
service:
	systemctl --user daemon-reload
	systemctl --user enable --now ssh-agent.socket
	systemctl --user disable --now gcr-ssh-agent.socket || true
	systemctl --user mask --now gpg-agent-ssh.socket || true

.PHONY: install link packages service
