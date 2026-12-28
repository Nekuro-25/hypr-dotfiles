-- =========================================================
-- HELPER BERSAMA
-- =========================================================
-- Memanggil fungsi hl.* lewat pcall: kalau satu opsi/rule tidak
-- dikenali versi Hyprland-mu, hanya bagian itu yang dilewati
-- (tercatat di `hyprctl rollinglog`), bukan seluruh file.
-- =========================================================

local lib = {}

local function guarded(tag, fn, arg)
	local ok, err = pcall(fn, arg)
	if not ok then
		print("[" .. tag .. "] dilewati: " .. tostring(err))
	end
end

function lib.config(tbl)
	guarded("config", hl.config, tbl)
end

function lib.window_rule(tbl)
	guarded("window rule '" .. tostring(tbl.name) .. "'", hl.window_rule, tbl)
end

function lib.layer_rule(tbl)
	guarded("layer rule '" .. tostring(tbl.name) .. "'", hl.layer_rule, tbl)
end

return lib
