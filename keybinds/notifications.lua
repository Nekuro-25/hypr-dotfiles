-- =========================================================
-- NOTIFICATION KEYBINDS
-- =========================================================
-- Controls for mako, following the same keyboard-first
-- philosophy as the rest of this config.
-- =========================================================

local mainMod = "SUPER"

-- SUPER + COMMA → Dismiss last notification
hl.bind(mainMod .. " + COMMA", hl.dsp.exec_cmd("makoctl dismiss"), {
    description = "Dismiss last notification",
})

-- SUPER + SHIFT + COMMA → Dismiss all notifications
hl.bind(mainMod .. " + SHIFT + COMMA", hl.dsp.exec_cmd("makoctl dismiss --all"), {
    description = "Dismiss all notifications",
})

-- SUPER + SHIFT + F → Mode fokus: sembunyikan Waybar + jangan ganggu
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("~/.config/hypr/scripts/focus-mode.sh"), {
    description = "Toggle focus mode (hide bar + do-not-disturb)",
})

-- SUPER + ALT + COMMA → Toggle do-not-disturb mode
hl.bind(mainMod .. " + ALT + COMMA", hl.dsp.exec_cmd("makoctl mode -t dnd; pkill -RTMIN+9 -x waybar"), {
    description = "Toggle do-not-disturb",
})
