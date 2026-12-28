-- =========================================================
-- GENERAL SETTINGS
-- =========================================================

local theme = require("config.theme")

-- Warna border aktif: gradien atau solid (lihat config/theme.lua)
local active_colors = theme.border_gradient and { theme.violet, theme.accent2 } or { theme.accent, theme.accent }

-- Opsi tambahan dipasang lewat try() (pcall, lihat config/lib.lua)
local try = require("config.lib").config

-- =========================================================
-- INTI
-- =========================================================

hl.config({
	general = {
		-- Gaps
		gaps_in = theme.gaps_in,
		gaps_out = theme.gaps_out,

		-- Borders
		border_size = theme.border_size,

		-- Stability over minimum latency
		allow_tearing = false,

		-- Primary tiling layout
		layout = "dwindle",

		-- Resize jendela dengan menyeret tepi (selain SUPER + klik kanan)
		resize_on_border = true,
		extend_border_grab_area = 15,
		hover_icon_on_border = true,

		-- Jendela floating "menempel" ke tepi jendela lain / layar saat digeser
		snap = {
			enabled = true,
			window_gap = 10,
			monitor_gap = 10,
		},

		-- Border colors: violet -> ice blue gradient on the focused window
		col = {
			active_border = {
				colors = active_colors,
				angle = theme.gradient_angle,
			},
			inactive_border = {
				colors = { theme.border_inactive_1, theme.border_inactive_2 },
				angle = theme.gradient_angle,
			},
		},
	},

	-- =====================================================
	-- WINDOW DECORATION
	-- =====================================================

	decoration = {
		-- Rounded corners (rounding_power > 2 = sudut lebih "smooth")
		rounding = theme.rounding,
		rounding_power = theme.rounding_power,

		-- Opacity
		-- Kitty sudah punya background_opacity = 0.95. Kalau inactive_opacity
		-- < 1.0, transparansi menumpuk (0.95 x 0.92 ~ 0.87) dan Firefox/video
		-- ikut tembus pandang. Jadi opacity dibiarkan 1.0 dan fokus ditandai
		-- dengan border, glow, dan dim_inactive yang tipis di bawah.
		active_opacity = 1.00,
		inactive_opacity = 1.00,

		-- Redupkan jendela tidak fokus sedikit saja
		dim_inactive = theme.dim_inactive,
		dim_strength = 0.08,
		dim_special = 0.3, -- scratchpad: latar digelapkan agar terasa "mengambang"

		-- Blur (set enabled = false if it hurts performance)
		blur = {
			enabled = true,
			size = theme.blur_size,
			passes = theme.blur_passes,
			vibrancy = 0.17,
			noise = 0.015,
			brightness = 0.9,
			popups = false, -- blur menu/popup aplikasi: beban GPU, nyaris tak terlihat
			ignore_opacity = true,
			new_optimizations = true,
		},

		-- Bayangan: diatur oleh gaya di config/theme.lua (flat = mati)
		shadow = {
			enabled = theme.shadow_enabled,
			range = theme.shadow_range,
			render_power = theme.shadow_power,
			color = theme.shadow_active,
			color_inactive = theme.shadow_inactive,
		},
	},

	-- =====================================================
	-- MISCELLANEOUS
	-- =====================================================

	misc = {
		-- Wallpaper handled by Hyprpaper
		force_default_wallpaper = 0,

		-- Remove default Hyprland branding
		disable_hyprland_logo = true,

		-- Layar menyala lagi saat tombol/mouse disentuh
		-- (dpms dimatikan lewat scripts/dpms.sh oleh hypridle)
		key_press_enables_dpms = true,
		mouse_move_enables_dpms = true,
	},
})

-- =========================================================
-- DWINDLE
-- =========================================================

hl.config({
	dwindle = {
		-- Preserve split orientation when possible
		preserve_split = true,

		-- Jendela baru selalu muncul di kanan/bawah (lebih bisa ditebak)
		force_split = 2,
	},
})

-- =========================================================
-- TAMBAHAN (dilindungi pcall)
-- =========================================================

-- Misc: anti-flash hitam, pemulihan lockscreen. Animasi resize/drag manual
-- dimatikan supaya jendela langsung mengikuti kursor.
try({
	misc = {
		font_family = theme.font,
		background_color = theme.bg,
		disable_splash_rendering = true,
		animate_manual_resizes = false,
		animate_mouse_windowdragging = false,
		allow_session_lock_restore = true, -- hyprlock crash -> bisa dipulihkan, bukan layar terbuka
	},
})

-- Binds: tekan SUPER + <angka> workspace yang sama = kembali ke sebelumnya;
-- scroll SUPER + roda mouse lebih responsif (default jeda 300 ms)
try({
	binds = {
		workspace_back_and_forth = true,
		allow_workspace_cycles = true,
		scroll_event_delay = 120,
	},
})

-- Kursor: sembunyi saat mengetik / diam 5 detik
try({
	cursor = {
		inactive_timeout = 5,
		hide_on_key_press = true,
	},
})

-- Matikan pesan update/donasi Hyprland
try({
	ecosystem = {
		no_update_news = true,
		no_donation_nag = true,
	},
})
