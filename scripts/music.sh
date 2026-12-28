#!/usr/bin/env bash
# =========================================================
# PEMUTAR MUSIK (SUPER + SHIFT + M)
# =========================================================
# Buka rmpc di workspace 10, atau pindah ke sana bila sudah terbuka.
# =========================================================

if hyprctl clients -j | jq -e 'any(.[]; .class == "rmpc")' >/dev/null; then
    hyprctl dispatch 'hl.dsp.focus({ workspace = 10 })' >/dev/null
else
    systemctl --user start mpd.service mpd-mpris.service
    exec uwsm app -- kitty --class rmpc rmpc
fi
