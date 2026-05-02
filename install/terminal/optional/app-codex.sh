#!/bin/bash

if ! command -v codex >/dev/null; then
  if ! command -v npm >/dev/null; then
    mise use --global node@lts
    eval "$(mise activate bash)"
  fi

  npm install -g @openai/codex
fi
