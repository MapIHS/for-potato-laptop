#!/usr/bin/env bash
set -euo pipefail

rm -f \
    "$HOME/.config/autostart/org.kde.discover.notifier.desktop" \
    "$HOME/.config/autostart/org.kde.kalendarac.desktop" \
    "$HOME/.config/autostart/geoclue-demo-agent.desktop" \
    "$HOME/.config/autostart/org.freedesktop.problems.applet.desktop" \
    "$HOME/.config/autostart/sealertauto.desktop" \
    "$HOME/.config/autostart/org.kde.xwaylandvideobridge.desktop"

systemctl --user unmask akonadi_control.service kde-baloo.service plasma-kaccess.service
kwriteconfig6 --file kwinrc --group Wayland --delete InputMethod
kwriteconfig6 --file kwinrc --group Wayland --delete VirtualKeyboardEnabled
kwriteconfig6 --file baloofilerc --group "Basic Settings" --key Indexing-Enabled true

echo "Optimasi KDE dibatalkan. Logout lalu login kembali."
