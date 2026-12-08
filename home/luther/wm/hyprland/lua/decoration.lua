-- Decoration configuration (Minimalist Blur, Subtle Rounding, Crisp Shadow)
-- Dynamically parameterized via vars.lua
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#decoration

local vars = require("vars")

hl.config({
    decoration = {
        rounding = vars.rounding or 6,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 0.94,

        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            vibrancy = 0.18,
        },

        shadow = {
            enabled = true,
            range = 12,
            render_power = 3,
            color = 0x44000000,
        },
    },
})
