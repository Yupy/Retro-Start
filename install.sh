#!/bin/bash
set -e
cd "$(dirname "$(readlink -f "$0")")"
[ "$(id -u)" = 0 ] && { echo "Please run this as yourself, without sudo."; exit 1; }
to="${XDG_DATA_HOME:-$HOME/.local/share}/cinnamon/applets"

mkdir -p "$to"; rm -rf "$to/RetroStart@Yupy"; cp -r RetroStart@Yupy "$to/"

echo "Installed. Now right-click the panel, choose Applets, and add \"Retro Start\"."
