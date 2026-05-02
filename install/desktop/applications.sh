#!/bin/bash

for script in ~/.local/share/omakub/applications/*.sh; do
  case "$(basename "$script")" in
  Basecamp.sh | HEY.sh) continue ;;
  esac

  source "$script"
done
