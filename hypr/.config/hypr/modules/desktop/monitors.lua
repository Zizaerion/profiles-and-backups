----------------
--- MONITORS ---
----------------



hl.monitor({
    output = "DP-1",
    mode = "2560x1440@120",
    position = "0x0",
    scale = 1,
    cm = "auto",
    bitdepth = 8,
    vrr = 2,
    sdr_eotf = "gamma22",
    icc =  "/home/nathan/.config/hypr/icc/LG_27GL83A.icc",
})

hl.monitor({
    output = "DP-2",
    mode = "3840x2160@120",
    position = "2560x-620",
    scale = 1.5,
    transform = 1,
    cm = "auto",
    bitdepth = 8,
    vrr = 2,
    sdr_eotf = "gamma22",
    icc = "/home/nathan/.config/hypr/icc/XG27UCGR.icc",
})
