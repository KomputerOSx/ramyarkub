#!/bin/bash

if ! command -v starship >/dev/null; then
  curl -sS https://starship.rs/install.sh | sh -s -- -y
fi

mkdir -p ~/.config
cp ~/.local/share/omakub/configs/starship.toml ~/.config/starship.toml
