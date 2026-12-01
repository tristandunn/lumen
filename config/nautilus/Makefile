install: packages configure

configure:
	gsettings set org.gnome.desktop.thumbnailers disable-all true

packages:
	sudo pacman -S --needed --noconfirm nautilus

.PHONY: install configure packages
