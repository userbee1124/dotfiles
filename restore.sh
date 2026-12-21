#!/bin/bash
cd "$(dirname "$0")" || exit 1
mkdir -p ~/.config/gtk-3.0 ~/.config/gtk-4.0 ~/.cache ~/.local/bin \
  ~/.local/share/fonts ~/.local/share/themes/wal/openbox-3 ~/Pictures
cp -a config/. ~/.config/
cp -a bin/. ~/.local/bin/ && chmod +x ~/.local/bin/*
cp -a fonts/. ~/.local/share/fonts/ && fc-cache -f
cp misc/font.state ~/.config/ 2>/dev/null
cp -a wallpapers ~/Pictures/ 2>/dev/nul
