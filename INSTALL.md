# Ramyarkub Install

This setup is intended for a fresh Ubuntu 24.04+ machine.

## Install

Clone this repo into the location expected by the installer:

```bash
sudo apt update
sudo apt install -y git
rm -rf ~/.local/share/omakub
git clone https://github.com/KomputerOSx/ramyarkub.git ~/.local/share/omakub
source ~/.local/share/omakub/install.sh
```

During setup, choose the optional apps, programming languages, tools, and databases you want installed.

## After Install

Reboot when prompted. Docker group membership and GNOME settings may not fully apply until after reboot.

Run Codex with:

```bash
codex
```

Run Claude Code with:

```bash
claude
```
