-- =========================================================
-- MONITOR
-- =========================================================
-- Skala layar laptop: 1.25 = ruang setara 1536x864 (lebih lega),
-- 1.5 = 1280x720 (teks lebih besar). Ganti lalu SUPER + SHIFT + R.
-- =========================================================

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.25 })

-- Aplikasi XWayland (mis. Wine) merender di resolusi asli layar: tajam,
-- tidak diperbesar. Ukurannya lebih kecil bila aplikasi tidak punya skala sendiri.
hl.config({ xwayland = { force_zero_scaling = true } })
