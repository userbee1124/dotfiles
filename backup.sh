#!/bin/bash
cd "$(dirname "$0")" || exit 1
mkdir -p config bin fonts firefox misc wallpapers

for d in labwc waybar foot fuzzel wal mako swaylock fontconfig nvim xdg-desktop-portal xdg-desktop-portal-wlr; do
  [ -d ~/.config/$d ] && rsync -a --delete ~/.config/$d/ config/$d/
done
# сгенерированные файлы не нужны, их создаёт setwall
rm -f config/mako/config config/swaylock/config

for f in setwall fontset shot tlpmode; do
  [ -f ~/.local/bin/$f ] && cp ~/.local/bin/$f bin/
done

cp ~/.local/share/fonts/*.ttf fonts/ 2>/dev/null
cp ~/.config/font.state misc/ 2>/dev/null
cp ~/.config/systemd/user/labwc-session.target misc/ 2>/dev/null
cp /etc/default/grub misc/grub.default 2>/dev/null
dnf repoquery --userinstalled 2>/dev/null >misc/packages-fedora.txt
echo "готово"
