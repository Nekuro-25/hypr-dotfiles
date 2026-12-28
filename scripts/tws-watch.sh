#!/usr/bin/env bash
# =========================================================
# JEDA MUSIK SAAT TWS TERPUTUS
# =========================================================
# Mendengarkan sinyal BlueZ (tanpa polling), supaya lagu tidak
# mendadak keluar dari speaker laptop.
# =========================================================

exec 9>"${XDG_RUNTIME_DIR:-/tmp}/tws-watch.lock"
flock -n 9 || exit 0

gdbus monitor --system --dest org.bluez 9>&- | while read -r line; do
    [[ "$line" == *"org.bluez.Device1"*"'Connected': <false>"* ]] || continue
    mac=${line%%:*}; mac=${mac##*/dev_}; mac=${mac//_/:}
    bluetoothctl info "$mac" | grep -q 'Icon: audio-' || continue
    playerctl --all-players pause 2>/dev/null
done
