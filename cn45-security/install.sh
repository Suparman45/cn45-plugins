#!/usr/bin/env bash
# Run as a normal user: ./install.sh [--local]
# Installs the root helper and polkit action. With --local, also copies the
# plugin into ~/.local/share/noctalia/plugins (overrides source installs).
set -euo pipefail
[[ $EUID -ne 0 ]] || { echo "Do not run with sudo"; exit 1; }
local_copy=false
case "${1:-}" in
    "") ;;
    --local) local_copy=true ;;
    -h|--help) echo "Usage: ./install.sh [--local]"; exit 0 ;;
    *) echo "Usage: ./install.sh [--local]" >&2; exit 1 ;;
esac
src="$(cd "$(dirname "$0")" && pwd)"
dest="${XDG_DATA_HOME:-$HOME/.local/share}/noctalia/plugins/cn45-security"

sudo install -Dm755 "$src/root/cn45-helper" /usr/lib/cn45/cn45-helper
sudo install -Dm644 "$src/root/org.cn45.security.policy" /usr/share/polkit-1/actions/org.cn45.security.policy

if $local_copy && [[ "$src" != "$dest" ]]; then
    mkdir -p "$dest"
    cp -r "$src"/. "$dest"/
fi
if pgrep -af 'hyprpolkitagent|polkit-gnome-authentication|polkit-kde-authentication|polkit-mate-authentication|lxqt-policykit-agent|lxpolkit'; then
    echo "WARNING: another polkit agent is running (above). Its dialog opens BEHIND the panel."
    echo "Remove it from autostart and set polkit_agent = true under [shell], see README.md"
fi
echo "Installed root helper and polkit action (needs Noctalia >= 5.4.0, plugin_api 43)."
if $local_copy; then
    echo "Local plugin copy installed at $dest."
    echo "Enable:  noctalia msg plugins enable suparman45/cn45-security"
else
    echo "Install the plugin from Noctalia: Settings > Plugins (source cn45-plugins), or:"
    echo "  noctalia msg plugins source add cn45-plugins git https://github.com/Suparman45/cn45-plugins"
    echo "  noctalia msg plugins enable suparman45/cn45-security"
fi
echo "Upgrade: noctalia msg plugins update cn45-plugins"
