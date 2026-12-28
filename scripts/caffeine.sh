#!/usr/bin/env bash
# =========================================================
# CAFFEINE — tahan layar tetap hidup
# =========================================================
# Mematikan hypridle (tanpa dim/lock/dpms/suspend otomatis),
# atau menyalakannya lagi. Kunci manual tetap berfungsi.
# =========================================================

flag="${XDG_RUNTIME_DIR:-/tmp}/caffeine" # dibaca ikon Waybar

if pgrep -x hypridle >/dev/null; then
    pkill -x hypridle
    touch "$flag"
    notify-send -a Caffeine "ENERGY DRINK ON" "Layar tidak akan redup, terkunci, atau suspend otomatis"
else
    setsid -f hypridle >/dev/null 2>&1
    rm -f "$flag"
    notify-send -a Caffeine "ENERGY DRINK OFF" "Auto-lock & suspend aktif kembali"
fi

# Perbarui ikon Waybar (tunggu hypridle benar-benar berhenti/berjalan)
sleep 0.2
pkill -RTMIN+10 -x waybar
