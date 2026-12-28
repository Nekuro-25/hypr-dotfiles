#!/usr/bin/env bash
# =========================================================
# SAMBUNG / PUTUS TWS (SUPER + SHIFT + B)
# =========================================================
# Ada TWS tersambung -> putuskan. Tidak ada -> coba sambungkan
# TWS yang sudah dipasangkan, mulai dari yang terakhir dipakai.
# =========================================================

last_file="${XDG_STATE_HOME:-$HOME/.local/state}/tws-last"
mkdir -p "$(dirname "$last_file")"
say() { notify-send -a TWS "$1" "$2"; }
is_audio() { bluetoothctl info "$1" | grep -q 'Icon: audio-'; }
name_of() { bluetoothctl info "$1" | sed -n 's/^\s*Alias: //p'; }

exec 9>"${XDG_RUNTIME_DIR:-/tmp}/tws.lock"
flock -n 9 || exit 0 # masih menyambungkan dari tekanan sebelumnya

while read -r _ mac _; do
    is_audio "$mac" || continue
    name=$(name_of "$mac")
    bluetoothctl disconnect "$mac" >/dev/null 2>&1 && say "COMPANION LEFT" "$name terputus"
    exit 0
done < <(bluetoothctl devices Connected)

bluetoothctl power on >/dev/null 2>&1
last=$(cat "$last_file" 2>/dev/null)
mapfile -t macs < <({ [[ -n "$last" ]] && echo "$last"; bluetoothctl devices Paired | awk '{print $2}'; } | awk '!seen[$0]++')

say "CALLING COMPANION" "Menyambungkan TWS..."
for mac in "${macs[@]}"; do
    is_audio "$mac" || continue
    if timeout 12 bluetoothctl connect "$mac" 2>&1 | grep -q 'Connection successful'; then
        echo "$mac" >"$last_file"
        say "COMPANION JOINED" "$(name_of "$mac") tersambung"
        exit 0
    fi
done
say "COMPANION NOT FOUND" "Pastikan TWS sudah dikeluarkan dari kotaknya"
exit 1
