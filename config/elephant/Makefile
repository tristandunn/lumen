install: packages link

link:
	mkdir -p $(HOME)/.config/elephant
	ln -sfnv $(shell pwd)/menus $(HOME)/.config/elephant/menus

packages:
	yay -S --needed --noconfirm elephant elephant-desktopapplications elephant-menus

.PHONY: install link packages
