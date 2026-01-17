#!/usr/bin/env bash

echo "Installing dotfiles (Mint)…"

mkdir -p ~/.config

cp -r ~/dotfiles/config/* ~/.config/
cp ~/dotfiles/home/.zshrc ~/

echo "Done. Restart i3 or log out/in."

