local mainMod = "SUPER"
local bin = "$HOME/.local/bin/zenith"
local rofi = "$HOME/.local/bin/zenith-rofi"

hl.bind(mainMod .. " + ALT + N", hl.dsp.exec_cmd(bin .. " --new"), {
	description = "Zenith: new sticky note",
})

hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("pkill -x rofi || " .. rofi), {
	description = "Zenith: search notes (rofi)",
})

hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd(bin), {
	description = "Zenith: open main window",
})

hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("pkill -x zenith || true"), {
	description = "Zenith: close all windows",
})
