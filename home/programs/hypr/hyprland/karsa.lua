local mon1 = "desc:AOC Q27G2G3R3B 137P6HA011487"

hl.monitor({ output = mon1, mode = "2560x1440@165.00Hz", position = "0x0", scale = 1, bitdepth = 10 })

hl.workspace_rule({ workspace = "1", monitor = mon1, default = true })
hl.workspace_rule({ workspace = "2", monitor = mon1 })
hl.workspace_rule({ workspace = "3", monitor = mon1 })
hl.workspace_rule({ workspace = "4", monitor = mon1 })
hl.workspace_rule({ workspace = "8", monitor = mon1 })
hl.workspace_rule({ workspace = "9", monitor = mon1 })

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "ctrl:nocaps,custom:repeatmods",
        kb_rules = "",

        follow_mouse = 1,

        sensitivity = 0.2,

        accel_profile = "flat",
    },

    opengl = {
        nvidia_anti_flicker = false,
    },

    debug = {
        damage_tracking = 0,
    },
})

hl.device({
    name = "glorious-model-o",
    sensitivity = -0.2,
    accel_profile = "flat",
})
