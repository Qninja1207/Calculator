#!/usr/bin/env bash
set -e

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
install_dir="$HOME/.local/bin"

mkdir -p "$install_dir"
cp "$script_dir/calculator_v3.sh" "$install_dir/calculator"
chmod 755 "$install_dir/calculator"

echo "Installed. Run it with: calculator"
if [[ ":$PATH:" != *":$install_dir:"* ]]; then
    echo 'Add this line to ~/.bashrc, then reopen your terminal:'
    echo 'export PATH="$HOME/.local/bin:$PATH"'
fi