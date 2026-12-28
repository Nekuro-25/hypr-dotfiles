#!/usr/bin/env bash
# =========================================================
# INFO LOCK SCREEN — dipakai label di hyprlock.conf
# Pemakaian: lock-info.sh battery | music [panjang maks]
# =========================================================

case "$1" in
battery)
    for bat in /sys/class/power_supply/BAT*; do
        [[ -r "$bat/capacity" ]] || continue
        read -r cap <"$bat/capacity"
        read -r status <"$bat/status"
        icons=($'\uf244' $'\uf243' $'\uf242' $'\uf241' $'\uf240')
        icon=${icons[$((cap >= 100 ? 4 : cap / 20))]}
        [[ "$status" == Charging ]] && icon=$'\uf0e7'
        printf '%s  %s%%\n' "$icon" "$cap"
        break
    done
    ;;
music)
    [[ "$(playerctl status 2>/dev/null)" == Playing ]] || exit 0
    text=$(playerctl metadata --format '{{title}} - {{artist}}' 2>/dev/null)
    text=${text% - }
    max=${2:-50}
    (( ${#text} > max )) && text="${text:0:max-1}…"
    # Judul dibaca sebagai Pango markup: escape karakter khusus
    text=${text//&/\&amp;}; text=${text//</\&lt;}; text=${text//>/\&gt;}
    printf '%s  %s\n' $'\uf001' "$text"
    ;;
esac
