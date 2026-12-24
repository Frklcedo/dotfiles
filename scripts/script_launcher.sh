#!/usr/bin/env bash

LIST="$HOME/.appscripts"

DMENU=(bemenu -i -H 20 --fn "FiraCode Nerd Font Mono Bold 9" --tb "#1e2127" --tf "#ffffff" --fb "#1e2127" --ff "#ffffff" --cb "#1e2127" --cf "#ffffff" --nb "#1e2127" --nf "#ffffff" --ab "#1e2127" --af "#ffffff" --hb "#ff90be" --hf "#282c34" --fbb "#fff000" --fbf "#ffeeff" -p "run >" --hp 6)

if ! command -v bemenu >/dev/null 2>&1; then
    DMENU=(dmenu)
fi

selected=$(< "$LIST" "${DMENU[@]}") || exit 0

[[ -z "$selected" ]] && exit 0

exec sh -c "$selected"
