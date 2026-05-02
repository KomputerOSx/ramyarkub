#!/bin/bash

if [ ! -f /etc/apt/sources.list.d/github-cli.list ]; then
    [ -f /usr/share/keyrings/githubcli-archive-keyring.gpg ] && sudo rm /usr/share/keyrings/githubcli-archive-keyring.gpg
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg status=none
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null
fi

sudo apt update
sudo apt install gh openssh-client -y

if ! gh auth status >/dev/null 2>&1; then
    gh auth login --git-protocol ssh --web
else
    gh config set git_protocol ssh -h github.com
fi

github_email="${OMAKUB_USER_EMAIL:-${GITHUB_EMAIL:-}}"
if [[ -z "${github_email//[[:space:]]/}" ]]; then
    echo "Skipping GitHub SSH setup because no email was provided"
    return
fi

machine_name="$(hostname)"
key_name="gh-cli-${machine_name}"
key_path="$HOME/.ssh/$key_name"
ssh_config="$HOME/.ssh/config"
tmp_config="$(mktemp)"

mkdir -p ~/.ssh
chmod 700 ~/.ssh

if [ ! -f "$key_path" ]; then
    ssh-keygen -t ed25519 -C "$github_email" -f "$key_path" -N ""
fi

if [ -f "$ssh_config" ]; then
    awk '
        /^# BEGIN omakub github ssh$/ { skip = 1; next }
        /^# END omakub github ssh$/ { skip = 0; next }
        !skip { print }
    ' "$ssh_config" >"$tmp_config"
fi

{
    printf '# BEGIN omakub github ssh\n'
    printf 'Host github.com\n'
    printf '    HostName github.com\n'
    printf '    User git\n'
    printf '    IdentityFile %s\n' "$key_path"
    printf '    IdentitiesOnly yes\n'
    printf '# END omakub github ssh\n'
    printf '\n'
    cat "$tmp_config"
} >"$ssh_config"
rm -f "$tmp_config"
chmod 600 "$ssh_config"

eval "$(ssh-agent -s)"
ssh-add "$key_path"

if ! gh ssh-key list | awk -v title="$key_name" '$0 ~ title { found = 1 } END { exit !found }'; then
    gh ssh-key add "$key_path.pub" --title "$key_name"
fi

ssh -T git@github.com || true
