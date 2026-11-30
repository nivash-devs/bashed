#!/usr/bin/env bash

set -euo pipefail

install_dir="${HOME}/.local/bin"
name="guess-bro"
URL="https://raw.githubusercontent.com/nivash-devs/bashed/main/game.sh"

if ! command -v curl >/dev/null 2>&1; then
    echo "you need curl for this" >&2
    exit 1

fi

mkdir -p "$install_dir"

curl -fsSL "$URL" -o "$install_dir/$name"

chmod +x "$install_dir/$name"

echo "installed $name to $install_dir"
echo "run it with $name"
