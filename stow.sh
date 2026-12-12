#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

stow \
  bash \
  brave-origin \
  environment \
  fastfetch \
  foot \
  gamemode \
  gtk \
  hypr \
  lazygit \
  local \
  mise \
  nvim \
  omarchy \
  starship \
  systemd \
  wireplumber

echo "Completed."
echo
echo "Enable systemd user service. Run:"
echo
echo "  systemctl --user daemon-reload"
echo "  systemctl --user enable --now omarchy-theme-bg-random.service"
echo
echo "Install the Hardware Monitor plugin. Run:"
echo
echo "  # add plugin"
echo "  omarchy plugin add https://github.com/meviusisback/omarchy-hw-monitor.git --enable"
echo "  # place plugin beside the clock, keeping the clock centered"
echo "  omarchy bar move meviusisback.hw-monitor --section centerBegin"
echo
echo "System files are not stowed. Copy them manually (do not symlink):"
echo
echo "  # backup old files"
echo "  sudo cp /usr/share/omarchy/default/splash/ui/Splash.qml /usr/share/omarchy/default/splash/ui/Splash.qml.bak"
echo
echo "  # copy new files"
echo "  sudo cp system/usr/share/omarchy/default/splash/ui/Splash.qml /usr/share/omarchy/default/splash/ui/Splash.qml"
echo
echo "  # regenerate luks splash screen"
echo "  sudo omarchy boot rebuild"
echo
echo
echo "Read more at: https://github.com/sanidhyy/dotfiles#package-using-stow"
