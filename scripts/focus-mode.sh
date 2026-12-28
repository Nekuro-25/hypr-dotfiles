#!/usr/bin/env bash
# =========================================================
# MODE FOKUS (SUPER + SHIFT + F)
# =========================================================
# Sembunyikan Waybar + aktifkan jangan ganggu; tekan lagi
# untuk mengembalikan.
# =========================================================

flag="${XDG_RUNTIME_DIR:-/tmp}/focus-mode"

if [[ -f "$flag" ]]; then
    rm -f "$flag"
    makoctl mode -r dnd >/dev/null
else
    touch "$flag"
    makoctl mode -a dnd >/dev/null
fi

pkill -USR1 -x waybar      # tampilkan/sembunyikan bar
pkill -RTMIN+9 -x waybar   # perbarui ikon DND
