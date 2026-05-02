#!/bin/bash

if [[ -v OMAKUB_FIRST_RUN_OPTIONAL_TOOLS ]]; then
  tools=$OMAKUB_FIRST_RUN_OPTIONAL_TOOLS
else
  AVAILABLE_TOOLS=("Claude Code" "Codex" "RxTerminal" "Tailscale")
  tools=$(gum choose "${AVAILABLE_TOOLS[@]}" --no-limit --height 7 --header "Select optional tools" | tr ' ' '-')
fi

if [[ -n "$tools" ]]; then
  for tool in $tools; do
    source "$OMAKUB_PATH/install/terminal/optional/app-${tool,,}.sh"
  done
fi
