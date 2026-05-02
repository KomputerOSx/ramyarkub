#!/bin/bash

# Run desktop installers
for installer in ~/.local/share/omakub/install/desktop/*.sh; do
  case "$(basename "$installer")" in
  app-obsidian.sh | app-pinta.sh) continue ;;
  esac

  source "$installer"
done

# Logout to pickup changes
gum confirm "Ready to reboot for all settings to take effect?" && sudo reboot || true
